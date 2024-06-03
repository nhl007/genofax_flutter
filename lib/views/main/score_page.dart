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
        leading: IconButton(
          onPressed: () {},
          splashRadius: 20,
          icon: Icon(
            size: 24,
            Icons.arrow_back_ios,
            color: MyTheme.colorSecondary,
          ),
        ),
      ),
      backgroundColor: MyTheme.colorBackground,
      body: Container(
        padding: EdgeInsets.all(
          MyTheme.marginRegular,
        ),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Card(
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
                  ),
                  SizedBox(
                    height: MyTheme.marginRegular,
                  ),
                  Card(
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
                            height: MyTheme.marginSmall,
                          ),
                          Text(
                            "This set of scores represents a holistic evaluation of your gut microbial health and composition. Your scores are compared with the healthy and unhealthy individuals in our database.",
                            style: textStyleSmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: GetX<KitController>(
                builder: (controller) {
                  if (kitController.latestReport.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.colorPrimary,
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
                              () => ReportDetailsPage(reportItem: kitController.latestReport[index]),
                            );
                          },
                        );
                      },
                    );
                  }
                },
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  SizedBox(
                    height: MyTheme.marginLarge,
                  ),
                  Container(
                    width: double.infinity,
                    height: 5,
                    color: MyTheme.colorViewBackground,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: MyTheme.marginMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: MyTheme.marginLarge,
                        ),
                        Text(
                          "Functions of microbiome",
                          style: textStyleHeadingSmall,
                        ),
                        SizedBox(
                          height: MyTheme.marginExtraSmall,
                        ),
                        Container(
                          width: 60,
                          height: 1.5,
                          color: MyTheme.colorSecondary,
                        ),
                        SizedBox(
                          height: MyTheme.marginMedium,
                        ),
                        Text(
                          "Bacteria in your gut perform specific functions which can be interpreted from their presence and abundance. Know the functions of your gut bacteria from our functional scores.",
                          style: textStyleRegular,
                        ),
                        SizedBox(
                          height: MyTheme.marginRegular,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: GetX<KitController>(
                builder: (controller) {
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
                            () => ReportDetailsPage(reportItem: kitController.microbiomeReport[index]),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  SizedBox(
                    height: MyTheme.marginLarge,
                  ),
                  Container(
                    width: double.infinity,
                    height: 5,
                    color: MyTheme.colorViewBackground,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: MyTheme.marginMedium),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: MyTheme.marginLarge,
                        ),
                        Text(
                          "Nutrition and foods",
                          style: textStyleHeadingSmall,
                        ),
                        SizedBox(
                          height: MyTheme.marginExtraSmall,
                        ),
                        Container(
                          width: 60,
                          height: 1.5,
                          color: MyTheme.colorSecondary,
                        ),
                        SizedBox(
                          height: MyTheme.marginMedium,
                        ),
                        Text(
                          "In the human gut, there are three major bacterial populations which are associated with the dietary contents e.g., fiber, protein, fat etc. Know more about the",
                          style: textStyleRegular,
                        ),
                        SizedBox(
                          height: MyTheme.marginSmall,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: GetX<KitController>(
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
                            () => NutritionReportDetailsPage(reportItem: kitController.nutritionReport[index]),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  SizedBox(
                    height: MyTheme.marginLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
