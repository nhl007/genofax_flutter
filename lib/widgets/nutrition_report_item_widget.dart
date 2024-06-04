import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/nutrition_report_progress.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../model/report_item.dart';
import '../my_theme.dart';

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
              color: MyTheme.colorMenuBackground,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: MyTheme.marginExtraSmall,
          ),
          Html(
            data: reportItem.description,
            style: {
              "body": htmlTextStyle.copyWith(
                fontSize: FontSize(
                  MyTheme.textSizeSmall,
                ),
              ),
            },
          ),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores[0],
          ),
          SizedBox(
            height: MyTheme.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores[1],
          ),
          Visibility(
            visible: reportItem.scores.length == 3,
            child: SizedBox(
              height: MyTheme.marginMedium,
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
            height: MyTheme.marginRegular,
          ),
        ],
      ),
    );
  }
}
