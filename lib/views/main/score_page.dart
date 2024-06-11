import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/views/kit/nutrition_report_details_page.dart';
import 'package:genofax_flutter/widgets/nutrition_report_item_widget.dart';
import 'package:get/get.dart';
import '../../my_theme.dart';
import '../../widgets/report_item_widget.dart';
import '../kit/kit_report_details_page.dart';

class ScorePage extends StatefulWidget {
  const ScorePage({Key? key}) : super(key: key);

  @override
  State<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends State<ScorePage> {
  var kitController = Get.put(KitController());

  @override
  void initState() {
    super.initState();
    kitController.fetchLatestReport();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.colorBackground,
        title: Text(
          "Scores",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: Container(
        padding: EdgeInsets.symmetric(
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
                  _gutStatusScoreCard(),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  _microbiomeFeaturesCard(),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  _functionsOfMicrobiomeCard(),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  _nutritionAndFoodReport(),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  _referenceCard(),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _gutStatusScoreCard() {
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
              "Your Gut Status™ Scores",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
                color: MyTheme.colorMenuBackground,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Text(
              "From your gut microbiome data, we generated 10+ scores on microbiome composition, function, and recommended a list of foods to promote your healthy gut microbiome.",
              style: textStyleSmall,
            ),
          ],
        ),
      ),
    );
  }

  _microbiomeFeaturesCard() {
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
              "Microbiome Features",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
                color: MyTheme.colorMenuBackground,
              ),
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            Text(
              "This set of scores represents a holistic evaluation of your gut microbial health and composition. Your scores are compared with the healthy and unhealthy individuals in our database.",
              style: textStyleSmall,
            ),
            GetX<KitController>(
              builder: (controller) {
                if (kitController.latestReport.isEmpty) {
                  return Container(
                    margin: EdgeInsets.all(
                      MyTheme.marginRegular,
                    ),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.colorPrimary,
                      ),
                    ),
                  );
                } else {
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: kitController.latestReport.length,
                    itemBuilder: (context, index) {
                      return ReportItemWidget(
                        reportItem: kitController.latestReport[index],
                        paddingExtra: 0,
                        onClicked: () {
                          Get.to(
                            () => ReportDetailsPage(
                                reportItem: kitController.latestReport[index]),
                          );
                        },
                      );
                    },
                  );
                }
              },
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            _footerTexts(),
          ],
        ),
      ),
    );
  }

  _functionsOfMicrobiomeCard() {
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
              "Functions of microbiome",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
                color: MyTheme.colorMenuBackground,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Text(
              "Bacteria in your gut perform specific functions which can be interpreted from their presence and abundance. Know the functions of your gut bacteria from our functional scores.",
              style: textStyleSmall,
            ),
            GetX<KitController>(
              builder: (controller) {
                if (kitController.microbiomeReport.isEmpty) {
                  return Container(
                    margin: EdgeInsets.all(
                      MyTheme.marginRegular,
                    ),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.colorPrimary,
                      ),
                    ),
                  );
                } else {
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: kitController.microbiomeReport.length,
                    itemBuilder: (context, index) {
                      return ReportItemWidget(
                        reportItem: kitController.microbiomeReport[index],
                        paddingExtra: 0,
                        onClicked: () {
                          Get.to(
                            () => ReportDetailsPage(
                                reportItem:
                                    kitController.microbiomeReport[index]),
                          );
                        },
                      );
                    },
                  );
                }
              },
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            _footerTexts(),
          ],
        ),
      ),
    );
  }

  _nutritionAndFoodReport() {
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
          children: [
            GetX<KitController>(
              builder: (controller) {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: kitController.nutritionReport.length,
                  itemBuilder: (context, index) {
                    return NutritionReportItemWidget(
                      reportItem: kitController.nutritionReport[index],
                      onClicked: () {
                        Get.to(
                          () => NutritionReportDetailsPage(
                              reportItem: kitController.nutritionReport[index]),
                        );
                      },
                    );
                  },
                );
              },
            ),
            SizedBox(
              height: MyTheme.marginMedium,
            ),
            _footerTexts(),
          ],
        ),
      ),
    );
  }

  _footerTexts() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Suboptimal",
          style: textStyleSmall,
        ),
        Text(
          "Normal",
          style: textStyleSmall,
        ),
        Text(
          "Ideal",
          style: textStyleSmall,
        ),
      ],
    );
  }

  _referenceCard() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      color: MyTheme.colorCardBackground,
      elevation: MyTheme.cardElevationRegular,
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
                "Reference",
                style: textStyleRegular.copyWith(
                  color: MyTheme.colorAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: MyTheme.colorAccent,
            )
          ],
        ),
      ),
    );
  }
}
