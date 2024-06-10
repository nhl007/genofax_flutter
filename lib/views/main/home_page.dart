import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/faq_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/kit/kit_report_download_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../../widgets/report_item_widget.dart';
import '../intro/onboarding_page.dart';
import '../kit/kit_report_details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var authController = Get.put(AuthController());
  var kitController = Get.put(KitController());
  var navigationController = Get.put(NavigationController());
  var faqController = Get.put(FaqController());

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Home",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          splashRadius: 20,
          icon: Icon(
            size: 24,
            Icons.notifications_none,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: GetX<AuthController>(
        builder: (controller) {
          if (authController.hasReport && !isApiCalled) {
            kitController.fetchLatestReport();
            kitController.fetchDashboardReport();
            kitController.fetchKitList();
            isApiCalled = true;
          }
          return Container(
            margin: EdgeInsets.symmetric(
              horizontal: MyTheme.marginRegular,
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
                        height: MyTheme.marginRegular,
                      ),
                      _kitInfoCard(),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      _healthMeterCard(),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      CustomCard(
                        child: GetX<KitController>(
                          builder: (controller) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Your Status",
                                  style: textStyleRegular.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginExtraSmall,
                                ),
                                Html(
                                  data: kitController.gutHealthText.value,
                                  style: {
                                    "body": htmlTextStyle.copyWith(
                                        fontSize: FontSize(
                                      MyTheme.textSizeSmall,
                                    )),
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                                      color: MyTheme.colorAverage,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            GetX<KitController>(
                              builder: (controller) {
                                return ListView.builder(
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount:
                                      kitController.latestReport.length > 3
                                          ? 3
                                          : kitController.latestReport.length,
                                  itemBuilder: (context, index) {
                                    return ReportItemWidget(
                                      reportItem:
                                          kitController.latestReport[index],
                                      paddingExtra: 8,
                                      onClicked: () {
                                        Get.to(
                                          () => ReportDetailsPage(
                                              reportItem: kitController
                                                  .latestReport[index]),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                                      color: MyTheme.colorAverage,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            GetX<KitController>(
                              builder: (controller) {
                                return ListView.builder(
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount:
                                      kitController.microbiomeReport.length > 3
                                          ? 3
                                          : kitController
                                              .microbiomeReport.length,
                                  itemBuilder: (context, index) {
                                    return ReportItemWidget(
                                      reportItem:
                                          kitController.microbiomeReport[index],
                                      paddingExtra: 8,
                                      onClicked: () {
                                        Get.to(
                                          () => ReportDetailsPage(
                                              reportItem: kitController
                                                  .microbiomeReport[index]),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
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
                            Text(
                              "Learn more",
                              style: textStyleSmall.copyWith(
                                color: MyTheme.colorSecondary,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      _gutMicrobiomeProfileCard(),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      _gutFoodAssociatedBacteriaCard(),
                      SizedBox(
                        height: MyTheme.marginRegular,
                      ),
                      _reportDownloadCard(),
                      SizedBox(
                        height: MyTheme.marginExtraLarge,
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
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.75,
            height: 200,
            child: GetX<AuthController>(builder: (controller) {
              return Card(
                color: MyTheme.white,
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kitController.dashboardCards.isNotEmpty
                            ? kitController.dashboardCards[0].name!
                            : "",
                        style: TextStyle(
                          color: MyTheme.colorTextHeading,
                          fontSize: MyTheme.textSizeLarge,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Text(
                        kitController.dashboardCards.isNotEmpty
                            ? kitController.dashboardCards[0].group!
                            : "",
                        style: textStyleSmall,
                      ),
                      Expanded(
                        child: SizedBox(
                          width: double.infinity,
                          height: 150,
                          child: SfRadialGauge(
                            axes: [
                              RadialAxis(
                                canScaleToFit: true,
                                startAngle: 170,
                                endAngle: 375,
                                showLabels: false,
                                showAxisLine: true,
                                showTicks: false,
                                minimum: 0,
                                maximum: 100,
                                ranges: [
                                  GaugeRange(
                                    startValue: 0,
                                    endValue: 10,
                                    color: const Color(0xFFC00000),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 10,
                                    endValue: 20,
                                    color: const Color(0xFFFF7F7F),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 20,
                                    endValue: 30,
                                    color: const Color(0xFFFFB2B2),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 30,
                                    endValue: 40,
                                    color: const Color(0xFFBAE2DA),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 40,
                                    endValue: 50,
                                    color: const Color(0xFF8CCEC1),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 50,
                                    endValue: 60,
                                    color: const Color(0xFF75C5B5),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 60,
                                    endValue: 70,
                                    color: const Color(0xFF47B19C),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 70,
                                    endValue: 80,
                                    color: const Color(0xFF199E83),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 80,
                                    endValue: 90,
                                    color: const Color(0xFF2B8472),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                  GaugeRange(
                                    startValue: 90,
                                    endValue: 100,
                                    color: const Color(0xFF0D4F42),
                                    startWidth: 30,
                                    endWidth: 30,
                                  ),
                                ],
                                /*axisLineStyle: AxisLineStyle(
                                                  thickness: 30,
                                                  color: MyTheme.white,
                                                  gradient: SweepGradient(
                                                    colors: <Color>[
                                                      MyTheme.colorExcellent,
                                                      MyTheme.colorSafe,
                                                      MyTheme.colorDanger,
                                                    ],
                                                    stops: const <double>[
                                                      0,
                                                      0.5,
                                                      1
                                                    ],
                                                  ),
                                                ),*/
                                pointers: <GaugePointer>[
                                  NeedlePointer(
                                    needleStartWidth: 1,
                                    needleEndWidth: 1,
                                    lengthUnit: GaugeSizeUnit.factor,
                                    needleLength: 0.99,
                                    value:
                                        kitController.dashboardCards.length > 1
                                            ? kitController
                                                .dashboardCards[0].position!
                                                .toDouble()
                                            : 1,
                                    enableAnimation: true,
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }),
          ),
          SizedBox(
            width: MyTheme.marginExtraSmall,
          ),
          Visibility(
            visible: isProbioticsAvailable,
            child: Expanded(
              flex: 1,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.75,
                height: 200,
                child: GetX<AuthController>(builder: (controller) {
                  return Card(
                    color: MyTheme.white,
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 12,
                        right: 12,
                        top: 12,
                        bottom: 4,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kitController.dashboardCards.length > 3
                                ? kitController.dashboardCards[3].name!
                                : "",
                            style: TextStyle(
                              color: MyTheme.colorTextHeading,
                              fontSize: MyTheme.textSizeLarge,
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginExtraSmall,
                          ),
                          Text(
                            kitController.dashboardCards.length > 3
                                ? kitController.dashboardCards[3].group!
                                : "",
                            style: textStyleSmall,
                          ),
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                const Spacer(),
                                Image.asset(
                                  "assets/icons/ic_probiotics.png",
                                  height: 60,
                                  width: 60,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.75,
            height: 200,
            child: GetX<AuthController>(builder: (controller) {
              return Card(
                color: MyTheme.white,
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kitController.dashboardCards.length > 1
                            ? kitController.dashboardCards[1].name!
                            : "",
                        style: TextStyle(
                          color: MyTheme.colorTextHeading,
                          fontSize: MyTheme.textSizeLarge,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Text(
                        kitController.dashboardCards.length > 1
                            ? kitController.dashboardCards[1].group!
                            : "",
                        style: textStyleSmall,
                      ),
                      Expanded(
                        child: SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: SfRadialGauge(
                            axes: [
                              RadialAxis(
                                canScaleToFit: true,
                                startAngle: 170,
                                endAngle: 375,
                                showLabels: false,
                                showAxisLine: true,
                                showTicks: false,
                                minimum: 0,
                                maximum: 10,
                                axisLineStyle: AxisLineStyle(
                                  thickness: 30,
                                  color: MyTheme.white,
                                  gradient: SweepGradient(
                                    colors: <Color>[
                                      MyTheme.colorDanger,
                                      MyTheme.colorSafe,
                                      MyTheme.colorExcellent,
                                    ],
                                    stops: const <double>[0, 0.5, 1],
                                  ),
                                ),
                                pointers: <GaugePointer>[
                                  NeedlePointer(
                                    needleStartWidth: 1,
                                    needleEndWidth: 1,
                                    lengthUnit: GaugeSizeUnit.factor,
                                    needleLength: 0.99,
                                    value:
                                        kitController.dashboardCards.length > 2
                                            ? kitController
                                                .dashboardCards[1].position!
                                                .toDouble()
                                            : 1,
                                    enableAnimation: true,
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
          SizedBox(
            width: MyTheme.marginExtraSmall,
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.75,
            height: 200,
            child: GetX<AuthController>(builder: (controller) {
              return Card(
                color: MyTheme.white,
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kitController.dashboardCards.length > 2
                            ? kitController.dashboardCards[2].name!
                            : "",
                        style: TextStyle(
                          color: MyTheme.colorTextHeading,
                          fontSize: MyTheme.textSizeLarge,
                        ),
                      ),
                      SizedBox(
                        height: MyTheme.marginExtraSmall,
                      ),
                      Text(
                        kitController.dashboardCards.length > 2
                            ? kitController.dashboardCards[2].group!
                            : "",
                        style: textStyleSmall,
                      ),
                      Expanded(
                        child: SizedBox(
                          height: 150,
                          width: double.infinity,
                          child: SfRadialGauge(
                            axes: [
                              RadialAxis(
                                canScaleToFit: true,
                                startAngle: 170,
                                endAngle: 375,
                                showLabels: false,
                                showAxisLine: true,
                                showTicks: false,
                                minimum: 0,
                                maximum: 10,
                                axisLineStyle: AxisLineStyle(
                                  thickness: 30,
                                  color: MyTheme.white,
                                  gradient: SweepGradient(
                                    colors: <Color>[
                                      MyTheme.colorDanger,
                                      MyTheme.colorSafe,
                                      MyTheme.colorExcellent,
                                    ],
                                    stops: const <double>[0, 0.5, 1],
                                  ),
                                ),
                                pointers: <GaugePointer>[
                                  NeedlePointer(
                                    needleStartWidth: 1,
                                    needleEndWidth: 1,
                                    lengthUnit: GaugeSizeUnit.factor,
                                    needleLength: 0.99,
                                    value:
                                        kitController.dashboardCards.length > 3
                                            ? kitController
                                                .dashboardCards[2].position!
                                                .toDouble()
                                            : 1,
                                    enableAnimation: true,
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _gutMicrobiomeProfileCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top Bacterial Genera",
            style: textStyleRegular.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Text(
            "Discover the diverse roles and functions of gut bacteria across various phyla defining their evolutionary connections.",
            style: textStyleSmall,
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Text(
            "Learn more",
            style: textStyleSmall.copyWith(
              color: MyTheme.colorSecondary,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  Widget _gutFoodAssociatedBacteriaCard() {
    return CustomCard(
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
            height: MyTheme.marginExtraSmall,
          ),
          Text(
            "Long-term diet influences gut bacteria, with Bacteroides, Prevotella, and Ruminococcus linked to meat, vegetable, and fiber-rich diets. Learn your gut’s unique combination of food-associated bacteria.",
            style: textStyleSmall,
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Text(
            "Learn more",
            style: textStyleSmall.copyWith(
              color: MyTheme.colorSecondary,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  Widget _reportDownloadCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      color: MyTheme.colorCardBackground,
      elevation: MyTheme.cardElevationRegular,
      child: GestureDetector(
        onTap: () {
          Get.to(() => const KitReportDownloadPage());
        },
        child: Container(
          decoration: BoxDecoration(
            color: MyTheme.colorTagBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(
              color: MyTheme.colorSecondary,
              width: 0.5,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.all(
            MyTheme.marginMedium,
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
    return Card(
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        decoration: BoxDecoration(
          color: MyTheme.colorCardBackground,
          border: Border.all(
            color: MyTheme.colorSecondary,
            width: 0.5,
          ),
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusRegular,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "User Name Here (March/2023)",
                style: textStyleSmall.copyWith(
                  color: MyTheme.colorAverage,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Image.asset(
              "assets/icons/ic_recycle.png",
              width: 30,
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
}
