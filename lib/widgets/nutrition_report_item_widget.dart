import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/nutrition_report_progress.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../model/report_item.dart';
import '../theme/style.dart';

class NutritionReportItemWidget extends StatelessWidget {
  FoodAndNutrition reportItem;
  VoidCallback onClicked;

  NutritionReportItemWidget({
    Key? key,
    required this.reportItem,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            reportItem.name,
            style: textStyleRegular.copyWith(
              color: ThemeColors.colorMenuBackground,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginExtraSmall,
          ),
          Html(
            data: reportItem.description,
            style: {
              "body": htmlTextStyle.copyWith(
                fontSize: FontSize(
                  ThemeColors.textSizeSmall,
                ),
              ),
            },
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores[0],
          ),
          SizedBox(
            height: ThemeColors.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores[1],
          ),
          Visibility(
            visible: reportItem.scores.length == 3,
            child: SizedBox(
              height: ThemeColors.marginMedium,
            ),
          ),
          Visibility(
            visible: reportItem.scores.length == 3,
            child: NutritionReportProgress(
              score:
                  reportItem.scores.length == 3 ? reportItem.scores[2] : null,
            ),
          ),
          SizedBox(
            height: ThemeColors.marginRegular,
          ),
        ],
      ),
    );
  }
}
