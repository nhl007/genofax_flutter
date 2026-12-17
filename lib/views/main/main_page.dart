import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:genofax_flutter/repository/api_client.dart';
import 'package:http/http.dart' as http;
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
import '../../service/notification_service.dart';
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
    _initialiseMessaging();
  }

  Future<void> _initialiseMessaging() async {
    await notificationServices.requestNotificationPermission();
    await notificationServices.foregroundMessage();
    if (!mounted) return;
    notificationServices.firebaseInit(context);
    await notificationServices.setupInteractMessage(context);
    notificationServices.listenForTokenRefresh();

    final String? token = await notificationServices.getDeviceToken();
    if (token != null) await notificationServices.saveToken(token);
  }

  @override
  void dispose() {
    // The GetX controllers are shared singletons that other pages still hold a
    // reference to, so this page must not dispose them.
    notificationServices.dispose();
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) =>
          _handleBack(didPop),
      child: _buildTabScaffold(index, colorScheme),
    );
  }

  Widget _buildTabScaffold(int index, ColorScheme colorScheme) {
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

  /// Android's back gesture pops the Navigator, and this page is the only route
  /// after login, so without this the app exited from any tab.
  Future<void> _handleBack(bool didPop) async {
    if (didPop) return;
    if (navigationController.selectedNavigation.value != 0) {
      navigationController.selectedNavigation.value = 0;
      return;
    }
    final bool shouldExit = await _confirmExit() ?? false;
    if (shouldExit) await SystemNavigator.pop();
  }

  Future<bool?> _confirmExit() {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text("Close Genofax?"),
        content: const Text("Do you want to leave the app?"),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text("Stay"),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text("Leave"),
          ),
        ],
      ),
    );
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
        padding: const EdgeInsets.symmetric(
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

  Future<void> _loadUserProfile() async {
    try {
      final http.Response response = await AuthRepository().getUserProfile();
      if (response.statusCode == 401 || response.statusCode == 403) {
        _logoutUser();
      }
    } on ApiException catch (error) {
      // A transport failure is not an authentication failure; signing the user
      // out because the network blipped was the previous behaviour.
      debugPrint('Profile probe failed: $error');
    }
  }

  void _logoutUser() async {
    Variables.authToken = "";
    await Variables.sharedPreferences.remove(Constants.KEY_AUTH_TOKEN);
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const OnBoardingPage()),
        (route) => false,
      );
    }
  }
}
