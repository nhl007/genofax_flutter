import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/faq_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../../widgets/report_item_widget.dart';
import '../intro/onboarding_page.dart';
import '../kit/food_page.dart';
import '../kit/kit_report_details_page.dart';
import '../kit/kit_report_download_page.dart';
import '../kit/supplement_page.dart';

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
          return CustomScrollView(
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
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.50,
                              height: 200,
                              child:
                                  GetX<AuthController>(builder: (controller) {
                                return Card(
                                  color: MyTheme.white,
                                  elevation: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          kitController
                                                  .dashboardCards.isNotEmpty
                                              ? kitController
                                                  .dashboardCards[0].name!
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
                                          kitController
                                                  .dashboardCards.isNotEmpty
                                              ? kitController
                                                  .dashboardCards[0].group!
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
                                                      color: const Color(
                                                          0xFFC00000),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 10,
                                                      endValue: 20,
                                                      color: const Color(
                                                          0xFFFF7F7F),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 20,
                                                      endValue: 30,
                                                      color: const Color(
                                                          0xFFFFB2B2),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 30,
                                                      endValue: 40,
                                                      color: const Color(
                                                          0xFFBAE2DA),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 40,
                                                      endValue: 50,
                                                      color: const Color(
                                                          0xFF8CCEC1),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 50,
                                                      endValue: 60,
                                                      color: const Color(
                                                          0xFF75C5B5),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 60,
                                                      endValue: 70,
                                                      color: const Color(
                                                          0xFF47B19C),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 70,
                                                      endValue: 80,
                                                      color: const Color(
                                                          0xFF199E83),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 80,
                                                      endValue: 90,
                                                      color: const Color(
                                                          0xFF2B8472),
                                                      startWidth: 30,
                                                      endWidth: 30,
                                                    ),
                                                    GaugeRange(
                                                      startValue: 90,
                                                      endValue: 100,
                                                      color: const Color(
                                                          0xFF0D4F42),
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
                                                      lengthUnit:
                                                          GaugeSizeUnit.factor,
                                                      needleLength: 0.99,
                                                      value: kitController
                                                                  .dashboardCards
                                                                  .length >
                                                              1
                                                          ? kitController
                                                              .dashboardCards[0]
                                                              .position!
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
                          ),
                          SizedBox(
                            width: MyTheme.marginExtraSmall,
                          ),
                          Visibility(
                            visible: isProbioticsAvailable,
                            child: Expanded(
                              flex: 1,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.50,
                                height: 200,
                                child:
                                    GetX<AuthController>(builder: (controller) {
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            kitController
                                                        .dashboardCards.length >
                                                    3
                                                ? kitController
                                                    .dashboardCards[3].name!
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
                                            kitController
                                                        .dashboardCards.length >
                                                    3
                                                ? kitController
                                                    .dashboardCards[3].group!
                                                : "",
                                            style: textStyleSmall,
                                          ),
                                          Expanded(
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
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
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginExtraSmall,
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.50,
                              height: 200,
                              child:
                                  GetX<AuthController>(builder: (controller) {
                                return Card(
                                  color: MyTheme.white,
                                  elevation: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          kitController.dashboardCards.length >
                                                  1
                                              ? kitController
                                                  .dashboardCards[1].name!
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
                                          kitController.dashboardCards.length >
                                                  1
                                              ? kitController
                                                  .dashboardCards[1].group!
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
                                                  startAngle: 200,
                                                  endAngle: 340,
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
                                                      stops: const <double>[
                                                        0,
                                                        0.5,
                                                        1
                                                      ],
                                                    ),
                                                  ),
                                                  pointers: <GaugePointer>[
                                                    NeedlePointer(
                                                      needleStartWidth: 1,
                                                      needleEndWidth: 1,
                                                      lengthUnit:
                                                          GaugeSizeUnit.factor,
                                                      needleLength: 0.99,
                                                      value: kitController
                                                                  .dashboardCards
                                                                  .length >
                                                              2
                                                          ? kitController
                                                              .dashboardCards[1]
                                                              .position!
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
                          ),
                          SizedBox(
                            width: MyTheme.marginExtraSmall,
                          ),
                          Expanded(
                            flex: 1,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.50,
                              height: 200,
                              child:
                                  GetX<AuthController>(builder: (controller) {
                                return Card(
                                  color: MyTheme.white,
                                  elevation: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          kitController.dashboardCards.length >
                                                  2
                                              ? kitController
                                                  .dashboardCards[2].name!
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
                                          kitController.dashboardCards.length >
                                                  2
                                              ? kitController
                                                  .dashboardCards[2].group!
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
                                                  startAngle: 200,
                                                  endAngle: 340,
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
                                                      stops: const <double>[
                                                        0,
                                                        0.5,
                                                        1
                                                      ],
                                                    ),
                                                  ),
                                                  pointers: <GaugePointer>[
                                                    NeedlePointer(
                                                      needleStartWidth: 1,
                                                      needleEndWidth: 1,
                                                      lengthUnit:
                                                          GaugeSizeUnit.factor,
                                                      needleLength: 0.99,
                                                      value: kitController
                                                                  .dashboardCards
                                                                  .length >
                                                              3
                                                          ? kitController
                                                              .dashboardCards[2]
                                                              .position!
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
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginLarge,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginRegular),
                      child: Row(
                        children: [
                          Icon(
                            Icons.insert_chart_outlined,
                            color: MyTheme.colorSecondary,
                          ),
                          SizedBox(
                            width: MyTheme.marginSmall,
                          ),
                          Text(
                            "Gut Health Summary",
                            style: textStyleTitle,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    Card(
                      color: MyTheme.white,
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: MyTheme.marginLarge,
                          bottom: MyTheme.marginMedium,
                          left: MyTheme.marginMedium,
                          right: MyTheme.marginMedium,
                        ),
                        child: GetX<KitController>(
                          builder: (controller) {
                            return Html(
                              data: kitController.gutHealthText.value,
                              style: {
                                "body": htmlTextStyle,
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginLarge,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginRegular),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Your Health Score",
                            style: textStyleTitle,
                          ),
                          GestureDetector(
                            onTap: () {
                              navigationController.selectedNavigation.value = 1;
                            },
                            child: Text(
                              "See all",
                              style: textStyleRegular.copyWith(
                                color: MyTheme.colorSecondary,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    Card(
                      color: MyTheme.white,
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MyTheme.marginRegular,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                    ),
                    SizedBox(
                      height: MyTheme.marginLarge,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginRegular),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/ic_recommendation.png",
                            height: 24,
                            width: 24,
                          ),
                          SizedBox(
                            width: MyTheme.marginSmall,
                          ),
                          Text(
                            "Recommendations",
                            style: textStyleTitle,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: Card(
                  color: MyTheme.white,
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MyTheme.marginMedium,
                      vertical: MyTheme.marginRegular,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Some intro about our personalized recommendation for probiotics, prebiotics and other supplements",
                          style: textStyleRegular,
                        ),
                        SizedBox(
                          height: MyTheme.marginMedium,
                        ),
                        Container(
                          width: double.infinity,
                          height: 1,
                          color: MyTheme.colorViewBackground,
                        ),
                        SizedBox(
                          height: MyTheme.marginMedium,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "Personalised probiotics & prebiotics",
                                style: textStyleTitle,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const SupplementPage());
                              },
                              child: Text(
                                "See all",
                                style: textStyleRegular.copyWith(
                                    color: MyTheme.colorSecondary),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Text(
                          "We recommend Personalized Probiotics™ that are formulated with the combination of probiotic bacterial strains required for your optimal gut health. In oppose to the over-the-counter generic probiotics, we select right probiotic strains for you and manufacure highly stable probiotic strains targeting your unique microbiome and health. Not only the Personalized Probiotics™, we also include Personalized Prebiotics that help to promote the growth and persistence of probiotic bacteria in your gut",
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextLight,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(
                          height: MyTheme.marginRegular,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "Particularized Foods",
                                style: textStyleTitle,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const FoodPage());
                              },
                              child: Text(
                                "See all",
                                style: textStyleRegular.copyWith(
                                    color: MyTheme.colorSecondary),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                        Text(
                          "Foods have strong influence on reshaping the gut microbiome since specific foods increase the growth of probiotic bacteria or decrease the pathogenic bacteria. The presence or absence of certain bacteria indicates which foods are utilized by your gut bacteria and hence, allow us to infer the food recommendations for your to improve your Gut Status™ scores.",
                          style: textStyleRegular.copyWith(
                            color: MyTheme.colorTextLight,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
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
}
