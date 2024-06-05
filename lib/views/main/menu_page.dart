import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/kit/add_kit/add_kit_page.dart';
import 'package:genofax_flutter/views/kit/kit_progress_list_page.dart';
import 'package:genofax_flutter/views/others/faq_list_page.dart';
import 'package:genofax_flutter/views/profile/edit_profile_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/auth_controller.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../questions/question_module_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  var navigationController = Get.put(NavigationController());
  var authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "More",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginRegular,
        ),
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _userInfoSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _accountSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _testAndSupplementSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _helpSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _faqSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _legalSectionCard(),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            _contactUsCard(),
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                _logoutUser();
              },
              color: MyTheme.colorMenuBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  MyTheme.cornerRadiusRegular,
                ),
              ),
              elevation: 1,
              minWidth: 150,
              height: 50,
              child: Text(
                "Log Out",
                style: textStyleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: MyTheme.white,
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
        Platform.isAndroid
            ? "market://details?id=$appId"
            : "https://apps.apple.com/au/app/genofax/id1659824945",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  _accountSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Account",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => const EditProfilePage());
              },
              child: Text(
                "Change Password",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                if (Variables.hasKit) {
                  Get.to(() => QuestionModulePage());
                }
              },
              child: Text(
                "Questionnaires",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _testAndSupplementSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tests & Supplements",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => AddKitPage());
              },
              child: Text(
                "Register a Kit",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => const KitProgressListPage());
              },
              child: Text(
                "Track Your Sample",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                if (Variables.hasKit) {
                  Get.to(() => const ShopPage());
                }
              },
              child: Text(
                "Shop Tests, Plans & Supplements",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _helpSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Help",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                _launchUrl(Uri.parse("https://www.genofax.com/blog"));
              },
              child: Text(
                "Blogs",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                _launchUrl(Uri.parse("https://genofax.com/contact-us"));
              },
              child: Text(
                "Contact Support",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _legalSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Legal",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            GestureDetector(
              onTap: () {
                _launchUrl(
                    Uri.parse("https://genofax.com/terms-and-conditions"));
              },
              child: Text(
                "Terms of Services",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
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
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _faqSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: GestureDetector(
        onTap: () {
          Get.to(() => const FaqListPage());
        },
        child: Container(
          decoration: BoxDecoration(
            color: MyTheme.colorCardBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.all(
            MyTheme.marginMedium,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Frequently Asked Questions",
                style: textStyleRegular.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: MyTheme.marginExtraSmall,
              ),
              RichText(
                text: TextSpan(
                  style: textStyleSmall,
                  children: [
                    const TextSpan(
                      text:
                          "Got Questions? We have Got Answers! Browse through our FAQs for insights into our process, your report, and more on our website - Genofax® - ",
                    ),
                    TextSpan(
                      text: " Frequently Asked Questions",
                      style: textStyleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: MyTheme.colorSecondary,
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactUsCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusLarge,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: GestureDetector(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
            color: MyTheme.colorWarningBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(
              color: MyTheme.colorWarning,
              width: 0.5,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.all(
            MyTheme.marginMedium,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Can’t find an answer? Contact us directly",
                    style: textStyleExtraSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: MyTheme.colorWarning,
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      style: textStyleExtraSmall.copyWith(
                        color: MyTheme.colorWarning,
                        fontWeight: FontWeight.bold,
                      ),
                      children: [
                        const TextSpan(
                          text: "Email - ",
                        ),
                        TextSpan(
                          text: " support@genofax.com",
                          style: textStyleExtraSmall.copyWith(
                            fontWeight: FontWeight.bold,
                            color: MyTheme.colorMenuBackground,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: MyTheme.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.all(
                    MyTheme.marginExtraSmall,
                  ),
                  child: Image.asset(
                    "assets/icons/ic_contact_us.png",
                    height: 20,
                    width: 20,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _userInfoSectionCard() {
    return Card(
      color: MyTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: GetX<AuthController>(builder: (controller) {
        return Container(
          decoration: BoxDecoration(
            color: MyTheme.colorCardBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.all(
            MyTheme.marginMedium,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      authController.userName,
                      style: textStyleRegular.copyWith(
                        fontWeight: FontWeight.bold,
                        color: MyTheme.colorMenuBackground,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => const EditProfilePage());
                    },
                    child: Image.asset(
                      "assets/icons/ic_profile_update.png",
                      height: 20,
                      width: 20,
                    ),
                  )
                ],
              ),
              Text(
                authController.userEmail,
                style: textStyleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
