import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/kit_controller.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/views/others/reference_page.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';
import 'package:genofax_flutter/widgets/nutrition_report_item_widget.dart';
import 'package:get/get.dart';
import '../../theme/style.dart';
import '../../widgets/report_item_widget.dart';
import '../kit/report/kit_report_details_page.dart';
import '../kit/report/nutrition_report_details_page.dart';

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
        title: Text(
          "Scores",
          style: textStyleRegular.copyWith(
            color: ThemeColors.colorSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(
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
                  _gutStatusScoreCard(),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  _microbiomeFeaturesCard(),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  _functionsOfMicrobiomeCard(),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  _nutritionAndFoodReport(),
                  SizedBox(
                    height: ThemeColors.marginRegular,
                  ),
                  _referenceCard(),
                  SizedBox(
                    height: ThemeColors.marginRegular,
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
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Gut Status™ Scores",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "From your gut microbiome data, we generated 10+ scores on microbiome composition, function, and recommended a list of foods to promote your healthy gut microbiome.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  _microbiomeFeaturesCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Microbiome Features",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "This set of scores represents a holistic evaluation of your gut microbial health and composition. Your scores are compared with the healthy and unhealthy individuals in our database.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          GetX<KitController>(
            builder: (controller) {
              if (kitController.healthScores.isEmpty) {
                return Container(
                  margin: EdgeInsets.all(
                    ThemeColors.marginRegular,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ThemeColors.colorPrimary,
                    ),
                  ),
                );
              } else {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: kitController.healthScores.length,
                  itemBuilder: (context, index) {
                    return ReportItemWidget(
                      reportItem: kitController.healthScores[index],
                      paddingExtra: 0,
                      onClicked: () {
                        Get.to(
                          () => ReportDetailsPage(
                            reportItem: kitController.healthScores[index],
                          ),
                        );
                      },
                    );
                  },
                );
              }
            },
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          _footerTexts(),
        ],
      ),
    );
  }

  _functionsOfMicrobiomeCard() {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Functions of microbiome",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Text(
            "Bacteria in your gut perform specific functions which can be interpreted from their presence and abundance. Know the functions of your gut bacteria from our functional scores.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          GetX<KitController>(
            builder: (controller) {
              if (kitController.functionalScores.isEmpty) {
                return Container(
                  margin: EdgeInsets.all(
                    ThemeColors.marginRegular,
                  ),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ThemeColors.colorPrimary,
                    ),
                  ),
                );
              } else {
                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: kitController.functionalScores.length,
                  itemBuilder: (context, index) {
                    return ReportItemWidget(
                      reportItem: kitController.functionalScores[index],
                      paddingExtra: 0,
                      onClicked: () {
                        Get.to(
                          () => ReportDetailsPage(
                            reportItem: kitController.functionalScores[index],
                          ),
                        );
                      },
                    );
                  },
                );
              }
            },
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          _footerTexts(),
        ],
      ),
    );
  }

  _nutritionAndFoodReport() {
    return CustomCard(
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
                          reportItem: kitController.nutritionReport[index],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          _footerTexts(),
        ],
      ),
    );
  }

  _footerTexts() {
    final textStyle = CommonTextStyle.bodySmall.copyWith(
      color: Theme.of(context).colorScheme.colorPrimary,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Suboptimal",
          style: textStyle,
        ),
        Text(
          "Normal",
          style: textStyle,
        ),
        Text(
          "Ideal",
          style: textStyle,
        ),
      ],
    );
  }

  _referenceCard() {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {
        Get.to(() => const ReferencePage());
      },
      child: CustomCard(
        backgroundColor: colorScheme.colorBackgroundButton,
        borderColor: colorScheme.colorTertiary,
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Reference",
                style: CommonTextStyle.titleMedium.copyWith(
                  color: colorScheme.colorHighlight,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: colorScheme.colorHighlight,
            )
          ],
        ),
      ),
    );
  }
}
