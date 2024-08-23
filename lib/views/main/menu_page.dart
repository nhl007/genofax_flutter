import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/blog/blog_list_page.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/kit/add_kit/add_kit_page.dart';
import 'package:genofax_flutter/views/others/contact_us_page.dart';
import 'package:genofax_flutter/views/others/faq_category_page.dart';
import 'package:genofax_flutter/views/profile/edit_profile_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/auth_controller.dart';
import '../../controller/theme_controller.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../kit/report/kit_report_download_page.dart';
import '../questions/question_module_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  var navigationController = Get.put(NavigationController());
  var authController = Get.put(AuthController());
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  void initState() {
    super.initState();
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "More",
          style: theme.textTheme.displayMedium,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: ThemeColors.marginRegular,
        ),
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _userInfoSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            CustomCard(
              child: Row(
                children: [
                  Text(
                    "Dark Mode",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  Obx(
                    () => Switch(
                      value: themeController.currentTheme == ThemeMode.dark,
                      onChanged: (value) {
                        themeController.changeThemeMode(value);
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _accountSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _testAndSupplementSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _helpSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _faqSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _legalSectionCard(),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            _contactUsCard(),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
            ),
            SizedBox(
              height: ThemeColors.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                _logoutUser();
              },
              color: theme.colorScheme.colorBackgroundButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ThemeColors.cornerRadiusRegular,
                ),
              ),
              elevation: 1,
              minWidth: 150,
              height: 50,
              child: Text(
                "Log Out",
                style: CommonTextStyle.titleSmall.copyWith(
                  color: theme.colorScheme.colorTextBody,
                ),
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraLarge,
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
          Variables.hasKit = false;
          Variables.hasReport = false;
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

  _accountSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Account",
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              if (Variables.hasKit) {
                Get.to(() => QuestionModulePage());
              }
            },
            child: Text(
              "Your Questionnaires",
              style: CommonTextStyle.titleSmall.copyWith(
                color: Variables.hasKit ? theme.colorScheme.colorTextSubtitle : theme.colorScheme.colorTextDisabled,
              ),
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              if (Variables.hasKit) {
                Get.to(() => const KitReportDownloadPage());
              }
            },
            child: Text(
              "Download Your Report",
              style: CommonTextStyle.titleSmall.copyWith(
                color: Variables.hasReport ? theme.colorScheme.colorTextSubtitle : theme.colorScheme.colorTextDisabled,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _testAndSupplementSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Tests & Supplements",
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              Get.to(() => AddKitPage());
            },
            child: Text(
              "Register a Kit",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              navigationController.selectedNavigation.value = -1;
            },
            child: Text(
              "Track Your Sample",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Visibility(
            visible: !Variables.isUserFromUSA,
            child: GestureDetector(
              onTap: () {
                Get.to(() => const ShopPage());
              },
              child: Text(
                "Shop Tests, Plans & Supplements",
                style: CommonTextStyle.titleSmall.copyWith(
                  color: theme.colorScheme.colorTextSubtitle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _helpSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Help",
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              Get.to(() => const BlogListPage());
            },
            child: Text(
              "Blogs",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              Get.to(() => const ContactUsPage());
            },
            child: Text(
              "Contact Support",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _legalSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Legal",
            style: theme.textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              _launchUrl(Uri.parse("https://genofax.com/terms-and-conditions"));
            },
            child: Text(
              "Terms of Services",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              _launchUrl(Uri.parse("https://genofax.com/privacy-policy"));
            },
            child: Text(
              "Privacy Policy",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _faqSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: GestureDetector(
        onTap: () {
          Get.to(() => const FaqCategoryPage());
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Frequently Asked Questions",
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            RichText(
              text: TextSpan(
                style: theme.textTheme.bodyMedium,
                children: [
                  const TextSpan(
                    text:
                        "Got Questions? We have Got Answers! Browse through our FAQs for insights into our process, your report, and more on our website - Genofax® - ",
                  ),
                  TextSpan(
                    text: " Frequently Asked Questions",
                    style: CommonTextStyle.titleSmall.copyWith(
                      color: theme.colorScheme.colorTextSubtitle,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _contactUsCard() {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        Get.to(() => const ContactUsPage());
      },
      child: CustomCard(
        backgroundColor: ThemeColors.colorWarningBackground,
        borderColor: ThemeColors.colorWarning,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Can’t find an answer? Contact us directly",
                  style: CommonTextStyle.bodySmall.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.colorHelp,
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: CommonTextStyle.bodySmall.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colorScheme.colorHelp,
                    ),
                    children: [
                      const TextSpan(
                        text: "Email - ",
                      ),
                      TextSpan(
                        text: " support@genofax.com",
                        style: CommonTextStyle.bodySmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.colorTextSubtitle,
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.colorTextInverse,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(
                  ThemeColors.marginExtraSmall,
                ),
                child: Image.asset(
                  "assets/icons/ic_contact_us.png",
                  height: 20,
                  width: 20,
                  color: colorScheme.colorHelp,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _userInfoSectionCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: GetX<AuthController>(
        builder: (controller) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      authController.userName,
                      style: theme.textTheme.titleMedium,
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
                      color: theme.colorScheme.colorPrimary,
                    ),
                  )
                ],
              ),
              Text(
                authController.userEmail,
                style: theme.textTheme.titleSmall,
              ),
            ],
          );
        },
      ),
    );
  }
}
