import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/questions/question_category_page.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../controller/kit_controller.dart';
import '../../model/nutrition_page_response.dart';
import '../../widgets/food_item_widget.dart';
import '../../widgets/report_item_widget.dart';
import '../../widgets/supplement_item_widget.dart';
import '../kit/add_kit_page.dart';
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

  final _foodList = [];
  final _supplementList = [];
  var healthSummery = "";
  var greetingText = "";

  @override
  void initState() {
    super.initState();
    _getGreetingText(DateTime.now().hour);
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: GetX<AuthController>(
        builder: (controller) {
          if(authController.hasReport){
            kitController.fetchLatestReport();
            kitController.fetchNutritionPageInfo();
            kitController.fetchDashboardReport();
          }
          return authController.hasReport
              ? CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          Stack(
                            children: [
                              Image.asset(
                                "assets/images/background_header_home.png",
                                width: double.infinity,
                                height: 220,
                                fit: BoxFit.cover,
                              ),
                              Positioned(
                                top: 170,
                                left: 15,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      greetingText,
                                      style: textStyleSmallLight,
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.65,
                                          child: GetX<AuthController>(
                                            builder: (controller) {
                                              return Text(
                                                authController.userName,
                                                style: TextStyle(
                                                    fontSize:
                                                        MyTheme.textSizeLarge,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                              );
                                            },
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: MyTheme.marginSmall,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const KitReportDownloadPage());
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: MyTheme.marginMedium,
                                  ),
                                  child: Text(
                                    "Download Report",
                                    style: textStyleNormal.copyWith(
                                      color: MyTheme.colorAccent,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginSmall,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: MyTheme.marginSmall),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.50,
                                    height: 200,
                                    child: GetX<AuthController>(
                                        builder: (controller) {
                                      return Card(
                                        elevation: 3,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                kitController.dashboardCards
                                                        .isNotEmpty
                                                    ? kitController
                                                        .dashboardCards[0].name!
                                                    : "",
                                                style: TextStyle(
                                                  color:
                                                      MyTheme.colorTextHeading,
                                                  fontSize:
                                                      MyTheme.textSizeLarge,
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    MyTheme.marginExtraSmall,
                                              ),
                                              Text(
                                                kitController.dashboardCards
                                                        .isNotEmpty
                                                    ? kitController
                                                        .dashboardCards[0]
                                                        .group!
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
                                                        startAngle: 200,
                                                        endAngle: 340,
                                                        showLabels: false,
                                                        showAxisLine: true,
                                                        showTicks: false,
                                                        minimum: 0,
                                                        maximum: 10,
                                                        axisLineStyle:
                                                            AxisLineStyle(
                                                          thickness: 30,
                                                          color: MyTheme.white,
                                                          gradient:
                                                              SweepGradient(
                                                            colors: <Color>[
                                                              MyTheme
                                                                  .colorExcellent,
                                                              MyTheme.colorSafe,
                                                              MyTheme
                                                                  .colorDanger,
                                                            ],
                                                            stops: const <
                                                                double>[
                                                              0,
                                                              0.5,
                                                              1
                                                            ],
                                                          ),
                                                        ),
                                                        pointers: <
                                                            GaugePointer>[
                                                          NeedlePointer(
                                                            needleStartWidth: 1,
                                                            needleEndWidth: 1,
                                                            lengthUnit:
                                                                GaugeSizeUnit
                                                                    .factor,
                                                            needleLength: 0.99,
                                                            value: kitController
                                                                        .dashboardCards
                                                                        .length >
                                                                    1
                                                                ? kitController
                                                                    .dashboardCards[
                                                                        0]
                                                                    .position!
                                                                    .toDouble()
                                                                : 1,
                                                            enableAnimation:
                                                                true,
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
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.50,
                                    height: 200,
                                    child: GetX<AuthController>(
                                        builder: (controller) {
                                      return Card(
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
                                                kitController.dashboardCards
                                                            .length >
                                                        3
                                                    ? kitController
                                                        .dashboardCards[3].name!
                                                    : "",
                                                style: TextStyle(
                                                  color:
                                                      MyTheme.colorTextHeading,
                                                  fontSize:
                                                      MyTheme.textSizeLarge,
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    MyTheme.marginExtraSmall,
                                              ),
                                              Text(
                                                kitController.dashboardCards
                                                            .length >
                                                        3
                                                    ? kitController
                                                        .dashboardCards[3]
                                                        .group!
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
                              ],
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginExtraSmall,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: MyTheme.marginSmall),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.50,
                                    height: 200,
                                    child: GetX<AuthController>(
                                        builder: (controller) {
                                      return Card(
                                        elevation: 3,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                kitController.dashboardCards
                                                            .length >
                                                        1
                                                    ? kitController
                                                        .dashboardCards[1].name!
                                                    : "",
                                                style: TextStyle(
                                                  color:
                                                      MyTheme.colorTextHeading,
                                                  fontSize:
                                                      MyTheme.textSizeLarge,
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    MyTheme.marginExtraSmall,
                                              ),
                                              Text(
                                                kitController.dashboardCards
                                                            .length >
                                                        1
                                                    ? kitController
                                                        .dashboardCards[1]
                                                        .group!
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
                                                        axisLineStyle:
                                                            AxisLineStyle(
                                                          thickness: 30,
                                                          color: MyTheme.white,
                                                          gradient:
                                                              SweepGradient(
                                                            colors: <Color>[
                                                              MyTheme
                                                                  .colorDanger,
                                                              MyTheme.colorSafe,
                                                              MyTheme
                                                                  .colorExcellent,
                                                            ],
                                                            stops: const <
                                                                double>[
                                                              0,
                                                              0.5,
                                                              1
                                                            ],
                                                          ),
                                                        ),
                                                        pointers: <
                                                            GaugePointer>[
                                                          NeedlePointer(
                                                            needleStartWidth: 1,
                                                            needleEndWidth: 1,
                                                            lengthUnit:
                                                                GaugeSizeUnit
                                                                    .factor,
                                                            needleLength: 0.99,
                                                            value: kitController
                                                                        .dashboardCards
                                                                        .length >
                                                                    2
                                                                ? kitController
                                                                    .dashboardCards[
                                                                        1]
                                                                    .position!
                                                                    .toDouble()
                                                                : 1,
                                                            enableAnimation:
                                                                true,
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
                                    width: MediaQuery.of(context).size.width *
                                        0.50,
                                    height: 200,
                                    child: GetX<AuthController>(
                                        builder: (controller) {
                                      return Card(
                                        elevation: 3,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                kitController.dashboardCards
                                                            .length >
                                                        2
                                                    ? kitController
                                                        .dashboardCards[2].name!
                                                    : "",
                                                style: TextStyle(
                                                  color:
                                                      MyTheme.colorTextHeading,
                                                  fontSize:
                                                      MyTheme.textSizeLarge,
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    MyTheme.marginExtraSmall,
                                              ),
                                              Text(
                                                kitController.dashboardCards
                                                            .length >
                                                        2
                                                    ? kitController
                                                        .dashboardCards[2]
                                                        .group!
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
                                                        axisLineStyle:
                                                            AxisLineStyle(
                                                          thickness: 30,
                                                          color: MyTheme.white,
                                                          gradient:
                                                              SweepGradient(
                                                            colors: <Color>[
                                                              MyTheme
                                                                  .colorDanger,
                                                              MyTheme.colorSafe,
                                                              MyTheme
                                                                  .colorExcellent,
                                                            ],
                                                            stops: const <
                                                                double>[
                                                              0,
                                                              0.5,
                                                              1
                                                            ],
                                                          ),
                                                        ),
                                                        pointers: <
                                                            GaugePointer>[
                                                          NeedlePointer(
                                                            needleStartWidth: 1,
                                                            needleEndWidth: 1,
                                                            lengthUnit:
                                                                GaugeSizeUnit
                                                                    .factor,
                                                            needleLength: 0.99,
                                                            value: kitController
                                                                        .dashboardCards
                                                                        .length >
                                                                    3
                                                                ? kitController
                                                                    .dashboardCards[
                                                                        2]
                                                                    .position!
                                                                    .toDouble()
                                                                : 1,
                                                            enableAnimation:
                                                                true,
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
                                    navigationController
                                        .selectedNavigation.value = 1;
                                  },
                                  child: Text(
                                    "See all",
                                    style: textStyleNormal.copyWith(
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
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: kitController
                                                    .latestReport.length >
                                                3
                                            ? 3
                                            : kitController.latestReport.length,
                                        itemBuilder: (context, index) {
                                          return ReportItemWidget(
                                            reportItem: kitController
                                                .latestReport[index],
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
                                style: textStyleNormal,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                      style: textStyleNormal.copyWith(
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
                                style: textStyleNormal.copyWith(
                                  color: MyTheme.colorTextLight,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(
                                height: MyTheme.marginMedium,
                              ),
                              SizedBox(
                                height: 130,
                                child: buildSupplementList(context),
                              ),
                              SizedBox(
                                height: MyTheme.marginRegular,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                      style: textStyleNormal.copyWith(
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
                                style: textStyleNormal.copyWith(
                                  color: MyTheme.colorTextLight,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(
                                height: MyTheme.marginSmall,
                              ),
                              /*SizedBox(
                      height: 110,
                      child: buildFoodList(context),
                    ),*/
                              SizedBox(
                                height: 165,
                                child: GetX<KitController>(
                                  builder: (controller) {
                                    return Scrollbar(
                                      scrollbarOrientation:
                                          ScrollbarOrientation.bottom,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            bottom: MyTheme.marginSmall),
                                        child: ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          physics: const ScrollPhysics(),
                                          scrollDirection: Axis.horizontal,
                                          itemCount:
                                              kitController.foodList.length,
                                          itemBuilder: (context, index) {
                                            return FoodItemWidget(
                                              food:
                                                  kitController.foodList[index],
                                              onClicked: (Food food) {
                                                showFoodDetailsBottomSheet(
                                                    food);
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : authController.isUserInfoLoaded
                  ? authController.hasKit
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Stack(
                              children: [
                                Image.asset(
                                  "assets/images/background_header_home.png",
                                  width: double.infinity,
                                  height: 220,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 170,
                                  left: 15,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        greetingText,
                                        style: textStyleSmallLight,
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.65,
                                            child: GetX<AuthController>(
                                              builder: (controller) {
                                                return Text(
                                                  authController.userName,
                                                  style: TextStyle(
                                                      fontSize:
                                                          MyTheme.textSizeLarge,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                                );
                                              },
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                SizedBox(
                                  height: MyTheme.marginExtraLarge,
                                ),
                                Text(
                                  "No Report Generated.",
                                  style: textStyleHeadingSmall.copyWith(
                                    color: MyTheme.colorTextDark,
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginExtraSmall,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginSmall),
                                  child: Text(
                                    "Please proceed to the questionnaires section to proceed.",
                                    textAlign: TextAlign.center,
                                    style: textStyleNormal,
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginRegular,
                                ),
                                MaterialButton(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginLarge),
                                  onPressed: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return const QuestionCategoryPage();
                                    }));
                                  },
                                  color: MyTheme.colorPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  height: 45,
                                  child: Text(
                                    "My Questionnaire",
                                    style: TextStyle(
                                        color: MyTheme.white,
                                        fontSize: MyTheme.textSizeSmall),
                                  ),
                                ),
                              ],
                            )
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Stack(
                              children: [
                                Image.asset(
                                  "assets/images/background_header_home.png",
                                  width: double.infinity,
                                  height: 220,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 170,
                                  left: 15,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        greetingText,
                                        style: textStyleSmallLight,
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.65,
                                            child: GetX<AuthController>(
                                              builder: (controller) {
                                                return Text(
                                                  authController.userName,
                                                  style: TextStyle(
                                                      fontSize:
                                                          MyTheme.textSizeLarge,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                                );
                                              },
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                SizedBox(
                                  height: MyTheme.marginExtraLarge,
                                ),
                                Text(
                                  "No Kit Added",
                                  style: textStyleHeadingSmall.copyWith(
                                    color: MyTheme.colorTextDark,
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginExtraSmall,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginSmall),
                                  child: Text(
                                    "Please add kit to proceed.",
                                    textAlign: TextAlign.center,
                                    style: textStyleNormal,
                                  ),
                                ),
                                SizedBox(
                                  height: MyTheme.marginRegular,
                                ),
                                MaterialButton(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: MyTheme.marginLarge),
                                  onPressed: () {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return const AddKitPage();
                                    }));
                                  },
                                  color: MyTheme.colorPrimary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  height: 45,
                                  child: Text(
                                    "Add Kit",
                                    style: TextStyle(
                                        color: MyTheme.white,
                                        fontSize: MyTheme.textSizeSmall),
                                  ),
                                ),
                              ],
                            )
                          ],
                        )
                  : Center(
                      child: CircularProgressIndicator(
                        backgroundColor: MyTheme.colorPrimary,
                        strokeWidth: 5,
                        color: MyTheme.colorItemBackground,
                      ),
                    );
        },
      ),
    );
  }

  buildFoodList(context) {
    if (_foodList.isNotEmpty) {
      return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _foodList.length,
        itemExtent: 110,
        itemBuilder: (context, index) {
          return FoodItemWidget(
            food: _foodList[index],
            onClicked: (Food food) {},
          );
        },
      );
    }
  }

  buildSupplementList(context) {
    if (_supplementList.isEmpty) {
      _supplementList.add(
        Supplement(
            id: 0,
            name: "Not Recommended",
            capsule_count: "",
            benefits: "",
            descriptions: ""),
      );
    }
    return Scrollbar(
      child: Padding(
        padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _supplementList.length,
          itemExtent: 180,
          itemBuilder: (context, index) {
            return SupplementItemWidget(
              supplement: _supplementList[index],
            );
          },
        ),
      ),
    );
  }

  void _getGreetingText(num time) {
    if (5 >= time || time > 21) {
      greetingText = "Good Night,";
    } else if (12 > time) {
      greetingText = "Good Morning,";
    } else if (16 > time) {
      greetingText = "Good Noon,";
    } else if (18 > time) {
      greetingText = "Good Afternoon,";
    } else if (21 > time) {
      greetingText = "Good Evening,";
    } else {
      greetingText = "Good Night,";
    }
    setState(() {});
  }

  void showFoodDetailsBottomSheet(Food food) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: MyTheme.colorBackground,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30.0),
              topRight: Radius.circular(30.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(MyTheme.marginRegular),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  children: [
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 24,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 120,
                  height: 120,
                  child: CachedNetworkImage(
                    imageUrl: food.imageUrl,
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) =>
                        Image.asset("assets/images/image_placeholder.png"),
                    errorWidget: (context, url, error) =>
                        Image.asset("assets/images/image_placeholder.png"),
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginMedium,
                ),
                Text(
                  food.name,
                  style: textStyleExtraLarge.copyWith(
                    color: MyTheme.colorTextDark,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
                Expanded(
                  child: Html(
                    data: food.description,
                    style: {
                      "body": htmlTextStyle,
                    },
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
