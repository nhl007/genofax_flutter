import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/others_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/theme/style.dart';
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
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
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
                      CustomCard(
                        child: GetX<KitController>(
                          builder: (controller) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Your Status",
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                SizedBox(
                                  height: ThemeColors.marginExtraSmall,
                                ),
                                Html(
                                  data: kitController.gutHealthText.value,
                                  style: {
                                    "body": htmlTextStyle.copyWith(
                                      fontSize: FontSize(
                                        ThemeColors.textSizeSmall,
                                      ),
                                    ),
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Gut Microbiome Scores",
                                  style: textStyleRegular.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    navigationController
                                        .selectedNavigation.value = 1;
                                  },
                                  child: Text(
                                    "See All",
                                    style: textStyleSmall.copyWith(
                                      color: ThemeColors.colorAverage,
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
                                  itemCount:
                                      kitController.healthScores.length > 3
                                          ? 3
                                          : kitController.healthScores.length,
                                  itemBuilder: (context, index) {
                                    return ReportStatusItem(
                                      reportItem:
                                          kitController.healthScores[index],
                                    );
                                  },
                                );
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Function of Microbiome",
                                  style: textStyleRegular.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    navigationController
                                        .selectedNavigation.value = 1;
                                  },
                                  child: Text(
                                    "See All",
                                    style: textStyleSmall.copyWith(
                                      color: ThemeColors.colorAverage,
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
                                  itemCount:
                                      kitController.functionalScores.length > 3
                                          ? 3
                                          : kitController
                                              .functionalScores.length,
                                  itemBuilder: (context, index) {
                                    return ReportStatusItem(
                                      reportItem:
                                          kitController.functionalScores[index],
                                    );
                                  },
                                );
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Top Bacterial Genera",
                              style: textStyleRegular.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(
                                vertical: ThemeColors.marginExtraSmall,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: ThemeColors.marginSmall,
                              ),
                              decoration: BoxDecoration(
                                color: ThemeColors.colorTagBackground,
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
                                          style: textStyleSmall.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: ThemeColors.colorSecondary,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.18,
                                        child: Text(
                                          "Level",
                                          style: textStyleSmall.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: ThemeColors.colorSecondary,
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
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: controller
                                                          .bacteriaList.length >
                                                      5
                                                  ? 5
                                                  : controller
                                                      .bacteriaList.length,
                                              itemBuilder: (context, index) {
                                                return TopBacteriaItem(
                                                  bacterium: controller
                                                      .bacteriaList[index],
                                                );
                                              },
                                            )
                                          : SizedBox(
                                              width: context.width,
                                              height: context.height * 0.7,
                                              child: Center(
                                                child:
                                                    CircularProgressIndicator(
                                                  color:
                                                      ThemeColors.colorPrimary,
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
                                style: textStyleSmall.copyWith(
                                  color: ThemeColors.colorSecondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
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
              thumbColor: ThemeColors.colorSecondary,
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
                  color: ThemeColors.colorPrimary,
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
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Discover the diverse roles and functions of gut bacteria across various phyla defining their evolutionary connections.",
              style: textStyleSmall,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Learn more",
              style: textStyleSmall.copyWith(
                color: ThemeColors.colorSecondary,
                fontWeight: FontWeight.bold,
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
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Long-term diet influences gut bacteria, with Bacteroides, Prevotella, and Ruminococcus linked to meat, vegetable, and fiber-rich diets. Learn your gut’s unique combination of food-associated bacteria.",
              style: textStyleSmall,
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              "Learn more",
              style: textStyleSmall.copyWith(
                color: ThemeColors.colorSecondary,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _reportDownloadCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusRegular,
        ),
      ),
      color: ThemeColors.colorCardBackground,
      elevation: ThemeColors.cardElevationRegular,
      child: GestureDetector(
        onTap: () {
          Get.to(() => const KitReportDownloadPage());
        },
        child: Container(
          decoration: BoxDecoration(
            color: ThemeColors.colorTagBackground,
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(
              color: ThemeColors.colorSecondary,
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
                  style: textStyleRegular.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Image.asset(
                "assets/icons/ic_download.png",
                height: 30,
                width: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _kitInfoCard() {
    return CustomCard(
      borderColor: ThemeColors.colorSecondary,
      child: GetX<KitController>(builder: (controller) {
        return controller.kitList.isNotEmpty
            ? Row(
                children: [
                  Expanded(
                    child: Text(
                      "${kitController.kitList.first.individual.name} (${DateFormat("MMM/y").format(
                        kitController.kitList.first.userRegisteredAt!,
                      )})",
                      style: textStyleSmall.copyWith(
                        color: ThemeColors.colorAverage,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      navigationController.selectedNavigation.value = -1;
                    },
                    child: Image.asset(
                      "assets/icons/ic_recycle.png",
                      width: 30,
                      height: 30,
                    ),
                  ),
                ],
              )
            : Container();
      }),
    );
  }
}
