import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/controller/auth_controller.dart';
import 'package:genofax_flutter/controller/faq_controller.dart';
import 'package:genofax_flutter/controller/navigation_controller.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/views/questions/question_category_page.dart';
import 'package:genofax_flutter/widgets/kit_progress_item_widget.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../controller/kit_controller.dart';
import '../../model/kit_info.dart';
import '../../model/nutrition_page_response.dart';
import '../../repository/auth_repository.dart';
import '../../utils/constants.dart';
import '../../utils/variables.dart';
import '../../widgets/faq_item_widget.dart';
import '../../widgets/food_item_widget.dart';
import '../../widgets/report_item_widget.dart';
import '../../widgets/supplement_item_widget.dart';
import '../intro/onboarding_page.dart';
import '../kit/add_kit/add_kit_page.dart';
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
    _getGreetingText(DateTime.now().hour);
    _loadUserProfile();
    authController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyTheme.colorBackground,
      body: GetX<AuthController>(
        builder: (controller) {
          if (authController.hasReport && !isApiCalled) {
            kitController.fetchLatestReport();
            kitController.fetchNutritionPageInfo();
            kitController.fetchDashboardReport();
            isApiCalled = true;
          } else if (authController.hasKit && !isApiCalled) {
            faqController.fetchFaqList(type: "no-report");
            kitController.fetchKitList();
            isApiCalled = true;
          } else if (!authController.hasKit && !isApiCalled) {
            faqController.fetchFaqList(type: "add-kit");
            //isApiCalled = true;
          }

          for (var element in kitController.dashboardCards) {
            if (element.tableName == "precision_supplements") {
              isProbioticsAvailable = true;
              break;
            }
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
                          _getHeaderLayout(),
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
                                    style: textStyleRegular.copyWith(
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
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.50,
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
                                                              MyTheme.colorExcellent,
                                                              MyTheme.colorSafe,
                                                              MyTheme.colorDanger,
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
                                                            value: kitController.dashboardCards.length > 1
                                                                ? kitController.dashboardCards[0].position!.toDouble()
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
                              ],
                            ),
                          ),
                          SizedBox(
                            height: MyTheme.marginExtraSmall,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginSmall),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.50,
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
                                                            stops: const <double>[0, 0.5, 1],
                                                          ),
                                                        ),
                                                        pointers: <GaugePointer>[
                                                          NeedlePointer(
                                                            needleStartWidth: 1,
                                                            needleEndWidth: 1,
                                                            lengthUnit: GaugeSizeUnit.factor,
                                                            needleLength: 0.99,
                                                            value: kitController.dashboardCards.length > 2
                                                                ? kitController.dashboardCards[1].position!.toDouble()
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
                                                            stops: const <double>[0, 0.5, 1],
                                                          ),
                                                        ),
                                                        pointers: <GaugePointer>[
                                                          NeedlePointer(
                                                            needleStartWidth: 1,
                                                            needleEndWidth: 1,
                                                            lengthUnit: GaugeSizeUnit.factor,
                                                            needleLength: 0.99,
                                                            value: kitController.dashboardCards.length > 3
                                                                ? kitController.dashboardCards[2].position!.toDouble()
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
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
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
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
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
                                        itemCount: kitController.latestReport.length > 3
                                            ? 3
                                            : kitController.latestReport.length,
                                        itemBuilder: (context, index) {
                                          return ReportItemWidget(
                                            reportItem: kitController.latestReport[index],
                                            paddingExtra: 8,
                                            onClicked: () {
                                              Get.to(
                                                () => ReportDetailsPage(reportItem: kitController.latestReport[index]),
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
                            padding: EdgeInsets.symmetric(horizontal: MyTheme.marginRegular),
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
                                      style: textStyleRegular.copyWith(color: MyTheme.colorSecondary),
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
                                height: MyTheme.marginMedium,
                              ),
                              SizedBox(
                                height: 140,
                                child: buildSupplementList(context),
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
                                      style: textStyleRegular.copyWith(color: MyTheme.colorSecondary),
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
                              SizedBox(
                                height: 165,
                                child: GetX<KitController>(
                                  builder: (controller) {
                                    return Scrollbar(
                                      scrollbarOrientation: ScrollbarOrientation.bottom,
                                      child: Padding(
                                        padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
                                        child: ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          physics: const ScrollPhysics(),
                                          scrollDirection: Axis.horizontal,
                                          itemCount: kitController.foodList.length,
                                          itemBuilder: (context, index) {
                                            return FoodItemWidget(
                                              food: kitController.foodList[index],
                                              onClicked: (Food food) {
                                                showFoodDetailsBottomSheet(food);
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
                      ? SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _getHeaderLayout(),
                              _getReportUnavailableLayout(),
                            ],
                          ),
                        )
                      : SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _getHeaderLayout(),
                              _getKitUnavailableLayout(),
                            ],
                          ),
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

  _getHeaderLayout() {
    return Stack(
      children: [
        Image.asset(
          "assets/images/background_header_home.png",
          width: double.infinity,
          height: 220,
          fit: BoxFit.fill,
        ),
        Positioned(
          top: 160,
          left: 15,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greetingText,
                style: textStyleSmallLight.copyWith(
                  color: MyTheme.colorSecondary,
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.65,
                    child: GetX<AuthController>(
                      builder: (controller) {
                        return Text(
                          authController.userName,
                          style: TextStyle(
                            fontSize: MyTheme.textSizeLarge,
                            fontWeight: FontWeight.bold,
                            color: MyTheme.colorSecondary,
                          ),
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
    );
  }

  _getKitUnavailableLayout() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: MyTheme.marginRegular,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(
              height: MyTheme.marginExtraLarge,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  "assets/icons/ic_add_kit.png",
                  height: 20,
                  width: 20,
                ),
                SizedBox(
                  width: MyTheme.marginSmall,
                ),
                Text(
                  "Register Your Kit",
                  style: textStyleExtraLarge.copyWith(
                    color: MyTheme.colorTextDark,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Text(
              "Let’s get you started! Register your kit to know your gut status.",
              style: textStyleRegular,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            MaterialButton(
              onPressed: () {
                Get.to(
                  () => AddKitPage(
                    isScanning: true,
                  ),
                );
              },
              elevation: 0,
              color: MyTheme.colorPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              minWidth: double.infinity,
              height: 45,
              child: Text(
                "Enable Camera Access".toUpperCase(),
                style: TextStyle(
                  color: MyTheme.white,
                  fontSize: MyTheme.textSizeSmall,
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            SizedBox(
              width: double.infinity,
              height: 45,
              child: OutlinedButton(
                onPressed: () {
                  Get.to(() => AddKitPage());
                },
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  side: BorderSide(
                    width: 1.0,
                    color: MyTheme.colorBorder,
                  ),
                  minimumSize: const Size.fromHeight(45),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/icons/ic_keyboard.png",
                      width: 18,
                      height: 18,
                    ),
                    SizedBox(
                      width: MyTheme.marginSmall,
                    ),
                    Text(
                      "Enter kit id manually".toUpperCase(),
                      style: TextStyle(
                        color: MyTheme.colorTextDark,
                        fontSize: MyTheme.textSizeSmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Visibility(
                visible: false,
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: MyTheme.marginSmall,
                      ),
                      child: Text(
                        "FAQ Section",
                        style: textStyleExtraLarge.copyWith(
                          color: MyTheme.colorTextDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginExtraSmall,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: MyTheme.marginSmall,
                      ),
                      child: Text(
                        "Got Questions? We've Got Answers! Browse through our FAQs for insights into our process, your report, and more.",
                        style: textStyleSmall,
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginRegular,
                    ),
                    GetX<FaqController>(
                      builder: (controller) {
                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: faqController.faqList.length,
                          itemBuilder: (context, index) {
                            return FaqItemWidget(
                              faqItem: faqController.faqList[index],
                              isExpanded: index == 0,
                            );
                          },
                        );
                      },
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  _getReportUnavailableLayout() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: MyTheme.marginMedium,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: MyTheme.marginRegular,
          ),
          GetX<KitController>(
            builder: (controller) {
              if (kitController.kitList.isEmpty) {
                return Container(
                  margin: EdgeInsets.all(
                    MyTheme.marginRegular,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(
                      backgroundColor: MyTheme.colorPrimary,
                      strokeWidth: 5,
                      color: MyTheme.colorItemBackground,
                    ),
                  ),
                );
              } else {
                if (dropDownHint.isEmpty) {
                  dropDownHint = "${kitController.kitList.last.individual.name} - ${kitController.kitList.last.code}";
                }
                return Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: MyTheme.colorItemBackground,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: MyTheme.marginMedium,
                        ),
                        child: DropdownButton(
                          value: selectedKit,
                          underline: const SizedBox(),
                          isExpanded: true,
                          hint: Text(
                            dropDownHint,
                            style: textStyleRegular,
                          ),
                          items: kitController.kitList.map((kitItem) {
                            return DropdownMenuItem(
                              value: kitItem,
                              child: Text(
                                "${kitItem.individual.name} - ${kitItem.code}",
                                style: textStyleRegular,
                              ),
                            );
                          }).toList(),
                          onChanged: (kitItem) {
                            if (selectedKit?.id != kitItem?.id) {
                              setState(() {
                                selectedKit = kitItem!;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MyTheme.marginMedium,
                    ),
                    KitProgressItemWidget(
                      kitInfo: selectedKit ?? kitController.kitList.last,
                    ),
                  ],
                );
              }
            },
          ),
          Card(
            color: MyTheme.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                MyTheme.cornerRadiusLarge,
              ),
            ),
            elevation: 3,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(
                MyTheme.marginMedium,
              ),
              child: Column(
                children: [
                  Text(
                    "Complete the Questionnaire",
                    style: textStyleExtraLarge.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraSmall,
                  ),
                  Text(
                    "Your report is shaping up! To enhance its accuracy and personalization, please complete our brief health questionnaire. Your insights await!",
                    style: textStyleSmall,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  MaterialButton(
                    elevation: 0,
                    hoverElevation: 0,
                    focusElevation: 0,
                    highlightElevation: 0,
                    onPressed: () {
                      Get.to(
                        () => QuestionCategoryPage(
                          kitInfo: selectedKit ?? kitController.kitList.last,
                        ),
                      );
                    },
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    height: 40,
                    child: Text(
                      "Click Here to Start",
                      style: TextStyle(
                        color: MyTheme.white,
                        fontSize: MyTheme.textSizeSmall,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: MyTheme.marginSmall,
          ),
          Card(
            color: MyTheme.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                MyTheme.cornerRadiusLarge,
              ),
            ),
            elevation: 3,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(
                MyTheme.marginMedium,
              ),
              child: Column(
                children: [
                  Text(
                    "Add Another Kit",
                    style: textStyleExtraLarge.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: MyTheme.marginExtraSmall,
                  ),
                  Text(
                    "Considering another kit for yourself or a loved one? Add it now and amplify your wellness journey.",
                    style: textStyleSmall,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: MyTheme.marginMedium,
                  ),
                  MaterialButton(
                    elevation: 0,
                    hoverElevation: 0,
                    focusElevation: 0,
                    highlightElevation: 0,
                    onPressed: () {
                      Get.to(() => AddKitPage());
                    },
                    color: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    height: 40,
                    child: Text(
                      "Register Kit",
                      style: TextStyle(
                        color: MyTheme.white,
                        fontSize: MyTheme.textSizeSmall,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          /*Container(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginSmall,
            ),
            child: Text(
              "FAQ Section",
              style: textStyleExtraLarge.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: MyTheme.marginSmall,
            ),
            child: Text(
              "Got Questions? We've Got Answers! Browse through our FAQs for insights into our process, your report, and more.",
              style: textStyleSmall,
            ),
          ),
          SizedBox(
            height: MyTheme.marginRegular,
          ),
          GetX<FaqController>(
            builder: (controller) {
              return ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                itemCount: faqController.faqList.length,
                itemBuilder: (context, index) {
                  return FaqItemWidget(
                    faqItem: faqController.faqList[index],
                    isExpanded: index == 0,
                  );
                },
              );
            },
          )*/
        ],
      ),
    );
  }

  buildSupplementList(context) {
    if (kitController.supplementList.isEmpty) {
      kitController.supplementList.add(
        Supplement(id: 0, name: "Not Recommended", capsule_count: "", benefits: "", descriptions: ""),
      );
    }
    return Scrollbar(
      child: Padding(
        padding: EdgeInsets.only(bottom: MyTheme.marginSmall),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: kitController.supplementList.length,
          itemExtent: 180,
          itemBuilder: (context, index) {
            return SupplementItemWidget(
              supplement: kitController.supplementList[index],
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
      isScrollControlled: true,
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
                    placeholder: (context, url) => Image.asset("assets/images/image_placeholder.png"),
                    errorWidget: (context, url, error) => Image.asset("assets/images/image_placeholder.png"),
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
                Html(
                  data: food.description,
                  style: {
                    "body": htmlTextStyle,
                  },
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
