import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/main/home_page.dart';
import 'package:genofax_flutter/views/main/microbiome_page.dart';
import 'package:genofax_flutter/views/main/my_kits_page.dart';
import 'package:genofax_flutter/views/main/progress_page.dart';
import 'package:genofax_flutter/views/main/score_page.dart';
import 'package:get/get.dart';

import '../../repository/auth_repository.dart';
import '../../service/NotificationService.dart';
import '../../utils/constants.dart';
import '../intro/onboarding_page.dart';
import 'menu_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  var navigationController = Get.put(NavigationController());
  var authController = Get.put(AuthController());
  var progressPage = const ProgressPage();
  var homepage = const HomePage();

  NotificationServices notificationServices = NotificationServices();

  final List _pages = [];

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    authController.fetchUserProfile();
    navigationController.selectedNavigation.value = 0;
    notificationServices.requestNotificationPermission();
    notificationServices.foregroundMessage();
    notificationServices.firebaseInit(context);
    notificationServices.setupInteractMessage(context);
    notificationServices.refreshToken();

    notificationServices.getDeviceToken().then((value) {
      saveFcmToken(value);
      if (kDebugMode) {
        print(value);
      }
    });
  }

  @override
  void dispose() {
    navigationController.dispose();
    authController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_isUserNameEmpty()) {
        if (!_isLoading()) {
          _loadUserProfile();
        }
        return _buildLoadingScreen();
      } else {
        _initializePagesIfNeeded();
        int index = _getPageIndex();
        return _buildScaffold(index);
      }
    });
  }

  bool _isUserNameEmpty() {
    return authController.userName.isEmpty;
  }

  bool _isLoading() {
    return authController.isLoading.value;
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      body: Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).colorScheme.colorPrimary,
        ),
      ),
    );
  }

  void _initializePagesIfNeeded() {
    if (_pages.isEmpty) _buildPages();
    if (_shouldShowProgressPage()) {
      _replaceHomePageWithProgressPage();
    } else if (_shouldShowHomePage()) {
      _replaceProgressPageWithHomePage();
    }
  }

  bool _shouldShowProgressPage() {
    return navigationController.selectedNavigation.value == -1;
  }

  bool _shouldShowHomePage() {
    return Variables.hasReport && _pages.contains(progressPage);
  }

  void _replaceHomePageWithProgressPage() {
    _pages.remove(homepage);
    if (!_pages.contains(progressPage)) _pages.insert(0, progressPage);
  }

  void _replaceProgressPageWithHomePage() {
    _pages.remove(progressPage);
    if (!_pages.contains(homepage)) _pages.insert(0, homepage);
  }

  int _getPageIndex() {
    return navigationController.selectedNavigation.value == -1 ? 0 : navigationController.selectedNavigation.value;
  }

  Widget _buildScaffold(int index) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _pages[index],
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: colorScheme.colorActiveBottomNav,
        unselectedItemColor: colorScheme.colorInactiveBottomNav,
        backgroundColor: colorScheme.colorBackgroundBottomNav,
        selectedFontSize: Dimens.textSizeExtraSmall,
        unselectedFontSize: Dimens.textSizeExtraSmall,
        type: BottomNavigationBarType.fixed,
        items: _getBottomNavigationItems(),
        onTap: changeTab,
      ),
    );
  }

  void changeTab(int index) {
    if (Variables.hasReport || (index != 1 && index != 2)) {
      navigationController.selectedNavigation.value = index;
    }
  }

  void saveFcmToken(String token) async {
    await AuthRepository().saveFcmToken(token: token);
  }

  void _buildPages() {
    _pages.add(Variables.hasReport ? homepage : progressPage);
    _pages.addAll([
      const ScorePage(),
      const MicrobiomePage(),
      const MyKitsPage(),
      const MenuPage(),
    ]);
  }

  List<BottomNavigationBarItem> _getBottomNavigationItems() {
    return [
      _buildBottomNavigationBarItem(
        iconPath: "assets/icons/ic_home.png",
        label: "Home",
      ),
      _buildBottomNavigationBarItem(
        iconPath: "assets/icons/ic_scores.png",
        label: "Scores",
        isDisabled: !Variables.hasReport,
        index: 1,
      ),
      _buildBottomNavigationBarItem(
        iconPath: "assets/icons/ic_microbiome.png",
        label: "Microbiome",
        isDisabled: !Variables.hasReport,
        index: 2,
      ),
      _buildBottomNavigationBarItem(
        iconPath: "assets/icons/ic_kits.png",
        label: "My Kits",
      ),
      _buildBottomNavigationBarItem(
        iconPath: "assets/icons/ic_more.png",
        label: "More",
      ),
    ];
  }

  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String iconPath,
    required String label,
    bool isDisabled = false,
    int? index,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: EdgeInsets.symmetric(
          vertical: Dimens.marginExtraSmall,
        ),
        child: ImageIcon(
          AssetImage(iconPath),
          color: _getIconColor(isDisabled, index),
        ),
      ),
      label: label,
    );
  }

  Color? _getIconColor(bool isDisabled, int? index) {
    final colorScheme = Theme.of(context).colorScheme;
    if (index != null && navigationController.selectedNavigation.value == index) {
      return colorScheme.colorHighlight;
    } else if (isDisabled) {
      return colorScheme.colorBackgroundDisabled;
    } else {
      return null;
    }
  }

  void _loadUserProfile() async {
    var response = await AuthRepository().getUserProfile();
    if (response.statusCode != 200) {
      _logoutUser();
    }
  }

  void _logoutUser() async {
    Variables.authToken = "";
    await Variables.sharedPreferences.remove(Constants.KEY_AUTH_TOKEN);
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const OnBoardingPage()),
        (route) => false,
      );
    }
  }
}
