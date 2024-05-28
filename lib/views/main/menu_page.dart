import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/kit/add_kit/add_kit_page.dart';
import 'package:genofax_flutter/views/kit/kit_progress_list_page.dart';
import 'package:genofax_flutter/views/kit/kit_report_download_page.dart';
import 'package:genofax_flutter/views/main/my_kist_page.dart';
import 'package:genofax_flutter/views/others/faq_list_page.dart';
import 'package:genofax_flutter/views/profile/edit_profile_page.dart';
import 'package:genofax_flutter/views/profile/password_update_page.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/auth_controller.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../questions/question_category_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  var authController = Get.put(AuthController());
  var navigationController = Get.put(NavigationController());

  bool _switchValue = false;

  @override
  void initState() {
    super.initState();
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: MyTheme.marginRegular,
                vertical: MyTheme.marginExtraLarge,
              ),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/image_menu_background.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  GetX<AuthController>(builder: (controller) {
                    return Text(
                      authController.userName,
                      style: TextStyle(
                        fontSize: MyTheme.textSizeSubHeadingLarge,
                        color: MyTheme.white,
                      ),
                    );
                  }),
                  Divider(
                    thickness: 1,
                    color: MyTheme.white,
                  ),
                  GetX<AuthController>(builder: (controller) {
                    return Text(
                      authController.userEmail,
                      style: TextStyle(
                        fontSize: MyTheme.textSizeExtraLarge,
                        color: MyTheme.white,
                      ),
                    );
                  }),
                  SizedBox(
                    height: MyTheme.marginExtraSmall,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular, vertical: MyTheme.marginLarge),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Vegetarian",
                          style: textStyleTitle,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text(
                          "Exclude meat, poultry, fish, and shellfish",
                          style: textStyleRegular,
                        ),
                      ],
                    ),
                  ),
                  CupertinoSwitch(
                    value: _switchValue,
                    onChanged: (value) {
                      setState(() {
                        _switchValue = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Card(
              color: MyTheme.white,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                  vertical: MyTheme.marginRegular,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "YOUR ACCOUNT",
                        style: textStyleTitle.copyWith(
                          color: MyTheme.colorTextLight,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Container(
                        color: MyTheme.colorViewBackground,
                        height: 1,
                        width: 70,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const EditProfilePage());
                        },
                        child: Text(
                          "Edit Profile",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const PasswordUpdatePage());
                        },
                        child: Text(
                          "Change Password",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          if (Variables.hasKit) {
                            Get.to(() => QuestionCategoryPage());
                          }
                        },
                        child: Text(
                          "Your Questionnaires",
                          style: textStyleLarge.copyWith(
                            color: Variables.hasKit ? MyTheme.colorSecondary : MyTheme.colorLightGray,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          if (Variables.hasReport) {
                            Get.to(() => const KitReportDownloadPage());
                          }
                        },
                        child: Text(
                          "Download Your Report",
                          style: textStyleLarge.copyWith(
                            color: Variables.hasReport ? MyTheme.colorSecondary : MyTheme.colorLightGray,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          _logoutUser();
                        },
                        child: Text(
                          "Logout",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Card(
              color: MyTheme.white,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                  vertical: MyTheme.marginRegular,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "TESTS & SUPPLEMENTS",
                        style: textStyleTitle.copyWith(
                          color: MyTheme.colorTextLight,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Container(
                        color: MyTheme.colorViewBackground,
                        height: 1,
                        width: 70,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => AddKitPage());
                        },
                        child: Text(
                          "Register a Kit",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          if (Variables.hasKit) {
                            Get.to(() => const KitProgressListPage());
                          }
                        },
                        child: Text(
                          "Track Your Sample",
                          style: textStyleLarge.copyWith(
                            color: Variables.hasKit ? MyTheme.colorSecondary : MyTheme.colorLightGray,
                          ),
                        ),
                      ),
                      Visibility(
                        visible: !Variables.isUserFromUSA,
                        child: SizedBox(
                          height: MyTheme.marginExtraSmall,
                        ),
                      ),
                      Visibility(
                        visible: !Variables.isUserFromUSA,
                        child: GestureDetector(
                          onTap: () {
                            navigationController.selectedNavigation.value = 3;
                          },
                          child: Text(
                            "Shop Tests, Plans & Supplements",
                            style: textStyleLarge.copyWith(
                              color: MyTheme.colorSecondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Card(
              color: MyTheme.white,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                  vertical: MyTheme.marginRegular,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "HELP",
                        style: textStyleTitle.copyWith(
                          color: MyTheme.colorTextLight,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Container(
                        color: MyTheme.colorViewBackground,
                        height: 1,
                        width: 30,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          _launchUrl(Uri.parse("https://genofax.com/contact-us"));
                        },
                        child: Text(
                          "Contact Support",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: openAppInAppStore,
                        child: Text(
                          "Send Feedback",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Visibility(
                        visible: !Variables.isUserFromUSA,
                        child: GestureDetector(
                          onTap: () {
                            _launchUrl(Uri.parse("https://www.genofax.com/blog"));
                          },
                          child: Text(
                            "Blogs",
                            style: textStyleLarge.copyWith(
                              color: MyTheme.colorSecondary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.to(() => const MyKitsPage());
                        },
                        child: Text(
                          "Frequently Asked Questions",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Card(
              color: MyTheme.white,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MyTheme.marginRegular,
                  vertical: MyTheme.marginRegular,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "LEGAL",
                        style: textStyleTitle.copyWith(
                          color: MyTheme.colorTextLight,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Container(
                        color: MyTheme.colorViewBackground,
                        height: 1,
                        width: 40,
                      ),
                      SizedBox(
                        height: MyTheme.marginSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          _launchUrl(Uri.parse("https://genofax.com/terms-and-conditions"));
                        },
                        child: Text(
                          "Terms of Service",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      GestureDetector(
                        onTap: () {
                          _launchUrl(Uri.parse("https://genofax.com/privacy-policy"));
                        },
                        child: Text(
                          "Privacy Policy",
                          style: textStyleLarge.copyWith(
                            color: MyTheme.colorSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(url) async {
    if (!await launchUrl(url)) {
      throw 'Could not launch $url';
    }
  }

  _logoutUser() async {
    Variables.authToken = "";
    await Variables.sharedPreferences.remove(Constants.KEY_AUTH_TOKEN);
    if (context.mounted) {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
        builder: (context) {
          return const OnBoardingPage();
        },
      ), (route) => false);
    }
  }

  void openAppInAppStore() {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? 'com.genofax.app' : '1582401116';
      final url = Uri.parse(
        Platform.isAndroid ? "market://details?id=$appId" : "https://apps.apple.com/au/app/genofax/id1659824945",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
