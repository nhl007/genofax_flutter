import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/kit/add_kit_page.dart';
import 'package:genofax_flutter/views/main/nutrition_page.dart';
import 'package:genofax_flutter/views/main/score_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:get/get.dart';

import '../../repository/auth_repository.dart';
import '../../service/NotificationService.dart';
import '../questions/question_category_page.dart';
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

  final List _pages = [const HomePage(), const ScorePage(), const NutritionPage(), const ShopPage(), const MenuPage()];

  @override
  void initState() {
    super.initState();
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
            // For Android (dark icons)
            statusBarBrightness: Brightness.light, // For iOS (dark icons)
          ),
        ),
        body: _pages[navigationController.selectedNavigation.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationController.selectedNavigation.value,
          selectedItemColor: MyTheme.colorAccent,
          unselectedItemColor: MyTheme.white,
          backgroundColor: MyTheme.colorPrimaryDark,
          selectedFontSize: MyTheme.textSizeExtraSmall,
          unselectedFontSize: MyTheme.textSizeExtraSmall,
          type: BottomNavigationBarType.fixed,
          items: [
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
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(
                  top: MyTheme.marginExtraSmall,
                  bottom: MyTheme.marginExtraSmall,
                ),
                child: const ImageIcon(
                  AssetImage("assets/icons/ic_scores.png"),
                ),
              ),
              label: "Health",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(
                  top: MyTheme.marginExtraSmall,
                  bottom: MyTheme.marginExtraSmall,
                ),
                child: const ImageIcon(
                  AssetImage("assets/icons/ic_nutrition.png"),
                ),
              ),
              label: "Nutrition",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(
                  top: MyTheme.marginExtraSmall,
                  bottom: MyTheme.marginExtraSmall,
                ),
                child: const ImageIcon(
                  AssetImage("assets/icons/ic_shopping_basket.png"),
                ),
              ),
              label: "Shop",
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(
                  top: MyTheme.marginExtraSmall,
                  bottom: MyTheme.marginExtraSmall,
                ),
                child: const ImageIcon(
                  AssetImage("assets/icons/ic_menu.png"),
                ),
              ),
              label: "Menu",
            ),
          ],
          onTap: (index) {
            changeTab(index);
          },
        ),
      );
    });
  }

  void changeTab(int index) {
    if (!Variables.hasKit && index > 0 && index < 3) {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return const AddKitPage();
      }));
    } else if (!Variables.hasReport && index > 0 && index < 3) {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return const QuestionCategoryPage();
      }));
    } else {
      navigationController.selectedNavigation.value = index;
    }
  }

  void saveFcmToken(String token) async {
    await AuthRepository().saveFcmToken(token: token);
  }
}
