import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/others_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/kit/report/bacterial_function_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/dashboard_gauge_card.dart';
import 'package:genofax_flutter/widgets/report_status_item.dart';
import 'package:genofax_flutter/widgets/top_bacteria_item.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../intro/onboarding_page.dart';
import '../kit/report/kit_report_download_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var authController = Get.put(AuthController());
  var kitController = Get.put(KitController());
  var navigationController = Get.put(NavigationController());
  var faqController = Get.put(OthersController());
  final ScrollController _scrollController = ScrollController();

  var healthSummery = "";
  var greetingText = "";
  var isProbioticsAvailable = false;
  var isApiCalled = false;

  KitInfo? selectedKit;
  var dropDownHint = "";

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
    authController.fetchUserProfile();
    kitController.fetchKitList();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
      body: GetX<AuthController>(
        builder: (controller) {
          if (authController.hasReport && !isApiCalled) {
            kitController.fetchDashboardReport();
            isApiCalled = true;
          }
          return Container(
            margin: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginRegular,
            ),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _kitInfoCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _healthMeterCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _healthStatusCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _microbiomeScoresCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _functionOfMicrobiomeCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _topBacterialGeneraCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _gutMicrobiomeProfileCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _gutFoodAssociatedBacteriaCard(),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      _reportDownloadCard(),
                      SizedBox(
                        height: ThemeColors.marginExtraLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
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
          return const OnBoardingPage();
        },
      ), (route) => false);
    }
  }

  Widget _healthMeterCard() {
    return SizedBox(
      height: 300,
      child: GetX<KitController>(
        builder: (controller) {
          if (controller.dashboardCards.isNotEmpty) {
            return RawScrollbar(
              thickness: 6,
              radius: Radius.circular(
                ThemeColors.cornerRadiusRegular,
              ),
              thumbColor: Theme.of(context).colorScheme.colorTertiary,
              controller: _scrollController,
              thumbVisibility: true,
              scrollbarOrientation: ScrollbarOrientation.bottom,
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: ThemeColors.marginRegular,
                ),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.dashboardCards.length,
                  itemBuilder: (context, index) {
                    return DashboardGaugeCard(
                      reportItem: controller.dashboardCards[index],
                    );
                  },
                ),
              ),
            );
          } else {
            return SizedBox(
              width: context.width,
              height: context.height * 0.7,
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.colorPrimary,
                  strokeWidth: 3,
                ),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _gutMicrobiomeProfileCard() {
    return GestureDetector(
      onTap: () {
        navigationController.selectedNavigation.value = 2;
      },
      child: CustomCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Gut Microbiome Profile",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Discover the diverse roles and functions of gut bacteria across various phyla defining their evolutionary connections.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Learn more",
              style: CommonTextStyle.titleSmall.copyWith(
                color: Theme.of(context).colorScheme.colorTextSubtitle,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _gutFoodAssociatedBacteriaCard() {
    return GestureDetector(
      onTap: () {
        navigationController.selectedNavigation.value = 1;
      },
      child: CustomCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Food Associated Bacteria",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Long-term diet influences gut bacteria, with Bacteroides, Prevotella, and Ruminococcus linked to meat, vegetable, and fiber-rich diets. Learn your gut’s unique combination of food-associated bacteria.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Learn more",
              style: CommonTextStyle.titleSmall.copyWith(
                color: Theme.of(context).colorScheme.colorTextSubtitle,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _reportDownloadCard() {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusRegular,
        ),
      ),
      elevation: ThemeColors.cardElevationRegular,
      child: GestureDetector(
        onTap: () {
          Get.to(() => const KitReportDownloadPage());
        },
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.colorBackgroundButton,
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(
              color: theme.colorScheme.colorTertiary,
              width: 0.5,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.all(
            ThemeColors.marginMedium,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "Download your report in PDF",
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Container(
                padding: EdgeInsets.all(
                  ThemeColors.marginExtraSmall,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.colorTextInverse,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Image.asset(
                  "assets/icons/ic_download.png",
                  height: 15,
                  width: 15,
                  color: theme.colorScheme.colorPrimary,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _kitInfoCard() {
    final theme = Theme.of(context);
    return CustomCard(
      borderColor: theme.colorScheme.tertiary,
      child: GetX<KitController>(builder: (controller) {
        return controller.kitList.isNotEmpty
            ? Row(
                children: [
                  Expanded(
                    child: Text(
                      "${kitController.kitList.first.individual.name} (${DateFormat("MMM/y").format(
                        kitController.kitList.first.userRegisteredAt!,
                      )})",
                      style: theme.textTheme.displaySmall,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      navigationController.selectedNavigation.value = -1;
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      padding: EdgeInsets.all(
                        ThemeColors.marginExtraSmall,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.colorTextInverse,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Image.asset(
                        "assets/icons/ic_swap.png",
                        height: 15,
                        width: 15,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              )
            : Container();
      }),
    );
  }

  Widget _healthStatusCard() {
    return CustomCard(
      child: GetX<KitController>(
        builder: (controller) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Status",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(
                height: ThemeColors.marginExtraSmall,
              ),
              Html(
                data: kitController.gutHealthText.value,
                style: {
                  "body": CommonTextStyle.htmlBodyMedium.copyWith(
                    color: Theme.of(context).colorScheme.colorTextBody,
                  ),
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _microbiomeScoresCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Gut Microbiome Scores",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              GestureDetector(
                onTap: () {
                  navigationController.selectedNavigation.value = 1;
                },
                child: Text(
                  "See All",
                  style: CommonTextStyle.bodyMedium.copyWith(
                    color: Theme.of(context).colorScheme.colorSecondary,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: ThemeColors.marginSmall,
          ),
          GetX<KitController>(
            builder: (controller) {
              return ListView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: kitController.healthScores.length > 3 ? 3 : kitController.healthScores.length,
                itemBuilder: (context, index) {
                  return ReportStatusItem(
                    reportItem: kitController.healthScores[index],
                  );
                },
              );
            },
          )
        ],
      ),
    );
  }

  Widget _functionOfMicrobiomeCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Function of Microbiome",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              GestureDetector(
                onTap: () {
                  navigationController.selectedNavigation.value = 1;
                },
                child: Text(
                  "See All",
                  style: CommonTextStyle.bodyMedium.copyWith(
                    color: Theme.of(context).colorScheme.colorSecondary,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: ThemeColors.marginSmall,
          ),
          GetX<KitController>(
            builder: (controller) {
              return ListView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: kitController.functionalScores.length > 3 ? 3 : kitController.functionalScores.length,
                itemBuilder: (context, index) {
                  return ReportStatusItem(
                    reportItem: kitController.functionalScores[index],
                  );
                },
              );
            },
          )
        ],
      ),
    );
  }

  Widget _topBacterialGeneraCard() {
    final theme = Theme.of(context);
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top Bacterial Genera",
            style: theme.textTheme.titleMedium,
          ),
          Container(
            margin: EdgeInsets.symmetric(
              vertical: ThemeColors.marginExtraSmall,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: ThemeColors.marginSmall,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.colorBackgroundButton,
            ),
            child: Column(
              children: [
                SizedBox(
                  height: ThemeColors.marginSmall,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Top 5 Bacterial Genera",
                        style: CommonTextStyle.titleSmall.copyWith(
                          color: Theme.of(context).colorScheme.colorBackgroundFocus,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.18,
                      child: Text(
                        "Level",
                        style: CommonTextStyle.titleSmall.copyWith(
                          color: theme.colorScheme.colorBackgroundFocus,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: ThemeColors.marginSmall,
                ),
                GetX<KitController>(
                  builder: (controller) {
                    return controller.bacteriaList.isNotEmpty
                        ? ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.bacteriaList.length > 5 ? 5 : controller.bacteriaList.length,
                            itemBuilder: (context, index) {
                              return TopBacteriaItem(
                                bacterium: controller.bacteriaList[index],
                              );
                            },
                          )
                        : SizedBox(
                            width: context.width,
                            height: context.height * 0.7,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: theme.colorScheme.colorPrimary,
                              ),
                            ),
                          );
                  },
                )
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Get.to(const BacterialFunctionPage());
            },
            child: Text(
              "Learn more",
              style: CommonTextStyle.titleSmall.copyWith(
                color: Theme.of(context).colorScheme.colorTextSubtitle,
              ),
            ),
          )
        ],
      ),
    );
  }
}
