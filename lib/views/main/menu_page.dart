import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/blog/blog_list_page.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/kit/add_kit/add_kit_page.dart';
import 'package:genofax_flutter/views/others/contact_us_page.dart';
import 'package:genofax_flutter/views/others/faq_category_page.dart';
import 'package:genofax_flutter/views/settings/settings_page.dart';
import 'package:genofax_flutter/views/profile/edit_profile_page.dart';
import 'package:genofax_flutter/views/shop/shop_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controller/auth_controller.dart';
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
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => const SettingsPage());
            },
            icon: Icon(
              Icons.settings_outlined,
              color: theme.colorScheme.colorPrimary,
            ),
            tooltip: "Settings",
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimens.marginRegular,
        ),
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _userInfoSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _accountSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _testAndSupplementSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _helpSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _faqSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _legalSectionCard(),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            _contactUsCard(),
            const SizedBox(
              height: Dimens.marginExtraLarge,
            ),
            const SizedBox(
              height: Dimens.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                _logoutUser();
              },
              color: theme.colorScheme.colorBackgroundButton,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  Dimens.cornerRadiusRegular,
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
            const SizedBox(
              height: Dimens.marginExtraLarge,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          GestureDetector(
            onTap: () {
              Get.to(() => const AddKitPage());
            },
            child: Text(
              "Register a Kit",
              style: CommonTextStyle.titleSmall.copyWith(
                color: theme.colorScheme.colorTextSubtitle,
              ),
            ),
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
          const SizedBox(
            height: Dimens.marginExtraSmall,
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
            const SizedBox(
              height: Dimens.marginExtraSmall,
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
        backgroundColor: colorScheme.colorBackgroundHelp,
        borderColor: colorScheme.colorHelp,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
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
            ),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.colorTextInverse,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(
                  Dimens.marginExtraSmall,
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
