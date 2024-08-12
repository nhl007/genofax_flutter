import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/style.dart';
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
      if (authController.userName.isEmpty) {
        if (authController.isLoading.value == false) {
          _loadUserProfile();
        }
        return Scaffold(
          backgroundColor: ThemeColors.colorBackground,
          body: Center(
            child: CircularProgressIndicator(
              color: ThemeColors.colorPrimary,
            ),
          ),
        );
      } else {
        if (_pages.isEmpty) _buildPages();
        var index = 0;
        if (navigationController.selectedNavigation.value == -1) {
          index = 0;
          _pages.remove(homepage);
          if (!_pages.contains(progressPage)) _pages.insert(0, progressPage);
        } else if (Variables.hasReport && _pages.contains(progressPage)) {
          _pages.remove(progressPage);
          if (!_pages.contains(homepage)) _pages.insert(0, homepage);
          index = navigationController.selectedNavigation.value;
        } else {
          index = navigationController.selectedNavigation.value;
        }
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
            selectedItemColor: ThemeColors.colorAccent,
            unselectedItemColor: ThemeColors.white,
            backgroundColor: ThemeColors.colorMenuBackground,
            selectedFontSize: ThemeColors.textSizeExtraSmall,
            unselectedFontSize: ThemeColors.textSizeExtraSmall,
            type: BottomNavigationBarType.fixed,
            items: _getBottomNavigationItems(),
            onTap: (index) {
              changeTab(index);
            },
          ),
        );
      }
    });
  }

  void changeTab(int index) {
    if (!Variables.hasReport && (index == 1 || index == 3)) {
    } else {
      navigationController.selectedNavigation.value = index;
    }
  }

  void saveFcmToken(String token) async {
    await AuthRepository().saveFcmToken(token: token);
  }

  _buildPages() {
    if (Variables.hasReport) {
      _pages.add(homepage);
    } else {
      _pages.add(progressPage);
    }
    _pages.add(const ScorePage());
    _pages.add(const MyKitsPage());
    _pages.add(const MicrobiomePage());
    _pages.add(const MenuPage());
  }

  _getBottomNavigationItems() {
    var navigationItems = <BottomNavigationBarItem>[];
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: ThemeColors.marginExtraSmall,
            bottom: ThemeColors.marginExtraSmall,
          ),
          child: const ImageIcon(
            AssetImage("assets/icons/ic_home.png"),
          ),
        ),
        label: "Home",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: ThemeColors.marginExtraSmall,
            bottom: ThemeColors.marginExtraSmall,
          ),
          child: ImageIcon(
            const AssetImage("assets/icons/ic_scores.png"),
            color: navigationController.selectedNavigation.value == 1
                ? ThemeColors.colorAccent
                : Variables.hasReport != true
                    ? ThemeColors.colorItemDisabled
                    : ThemeColors.white,
          ),
        ),
        label: "Scores",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: ThemeColors.marginExtraSmall,
            bottom: ThemeColors.marginExtraSmall,
          ),
          child: const ImageIcon(
            AssetImage("assets/icons/ic_kits.png"),
          ),
        ),
        label: "My Kits",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: ThemeColors.marginExtraSmall,
            bottom: ThemeColors.marginExtraSmall,
          ),
          child: ImageIcon(
            const AssetImage("assets/icons/ic_microbiome.png"),
            color: navigationController.selectedNavigation.value == 3
                ? ThemeColors.colorAccent
                : Variables.hasReport != true
                    ? ThemeColors.colorItemDisabled
                    : ThemeColors.white,
          ),
        ),
        label: "Microbiome",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: ThemeColors.marginExtraSmall,
            bottom: ThemeColors.marginExtraSmall,
          ),
          child: const ImageIcon(
            AssetImage("assets/icons/ic_more.png"),
          ),
        ),
        label: "More",
      ),
    );
    return navigationItems;
  }

  _loadUserProfile() async {
    var response = await AuthRepository().getUserProfile();
    if (response.statusCode != 200) {
      _logoutUser();
    }
  }

  _logoutUser() async {
    Variables.authToken = "";
    await Variables.sharedPreferences.remove(Constants.KEY_AUTH_TOKEN);
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (context) {
          Variables.hasKit = false;
          Variables.hasReport = false;
          return const OnBoardingPage();
        },
      ), (route) => false);
    }
  }
}
