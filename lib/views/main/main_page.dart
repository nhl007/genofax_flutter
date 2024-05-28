import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/main/microbiome_page.dart';
import 'package:genofax_flutter/views/main/my_kist_page.dart';
import 'package:genofax_flutter/views/main/score_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:get/get.dart';

import '../../repository/auth_repository.dart';
import '../../service/NotificationService.dart';
import 'home_page.dart';
import 'menu_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  var navigationController = Get.put(NavigationController());

  NotificationServices notificationServices = NotificationServices();

  final List _pages = [];

  @override
  void initState() {
    super.initState();
    _buildPages();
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
  Widget build(BuildContext context) {
    return GetX<NavigationController>(builder: (controller) {
      return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.light,
          ),
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _pages[navigationController.selectedNavigation.value],
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationController.selectedNavigation.value,
          selectedItemColor: MyTheme.colorAccent,
          unselectedItemColor: MyTheme.white,
          backgroundColor: MyTheme.colorMenuBackground,
          selectedFontSize: MyTheme.textSizeExtraSmall,
          unselectedFontSize: MyTheme.textSizeExtraSmall,
          type: BottomNavigationBarType.fixed,
          items: _getBottomNavigationItems(),
          onTap: (index) {
            changeTab(index);
          },
        ),
      );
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
    _pages.add(const HomePage());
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
            top: MyTheme.marginExtraSmall,
            bottom: MyTheme.marginExtraSmall,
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
            top: MyTheme.marginExtraSmall,
            bottom: MyTheme.marginExtraSmall,
          ),
          child: ImageIcon(
            const AssetImage("assets/icons/ic_scores.png"),
            color: navigationController.selectedNavigation.value == 1
                ? MyTheme.colorAccent
                : Variables.hasReport != true
                    ? MyTheme.colorItemDisabled
                    : MyTheme.white,
          ),
        ),
        label: "Scores",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: MyTheme.marginExtraSmall,
            bottom: MyTheme.marginExtraSmall,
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
            top: MyTheme.marginExtraSmall,
            bottom: MyTheme.marginExtraSmall,
          ),
          child: ImageIcon(
            const AssetImage("assets/icons/ic_microbiome.png"),
            color: navigationController.selectedNavigation.value == 3
                ? MyTheme.colorAccent
                : Variables.hasReport != true
                    ? MyTheme.colorItemDisabled
                    : MyTheme.white,
          ),
        ),
        label: "Microbiome",
      ),
    );
    navigationItems.add(
      BottomNavigationBarItem(
        icon: Padding(
          padding: EdgeInsets.only(
            top: MyTheme.marginExtraSmall,
            bottom: MyTheme.marginExtraSmall,
          ),
          child: const ImageIcon(
            AssetImage("assets/icons/ic_more.png"),
          ),
        ),
        label: "Menu",
      ),
    );
    return navigationItems;
  }
}
