import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/nutrition_report_progress.dart';

import '../model/report_item.dart';
import '../theme/dimens.dart';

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
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onClicked,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            reportItem.name,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(
            height: Dimens.marginExtraSmall,
          ),
          Html(
            data: reportItem.description,
            style: {
              "body": CommonTextStyle.htmlBodyMedium.copyWith(
                color: theme.colorScheme.colorTextBody,
              ),
            },
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores.isNotEmpty ? reportItem.scores[0] : null,
          ),
          const SizedBox(
            height: Dimens.marginMedium,
          ),
          NutritionReportProgress(
            score: reportItem.scores.length > 1 ? reportItem.scores[1] : null,
          ),
          Visibility(
            visible: reportItem.scores.length == 3,
            child: const SizedBox(
              height: Dimens.marginMedium,
            ),
          ),
          Visibility(
            visible: reportItem.scores.length == 3,
            child: NutritionReportProgress(
              score: reportItem.scores.length > 2 ? reportItem.scores[2] : null,
            ),
          ),
          const SizedBox(
            height: Dimens.marginRegular,
          ),
        ],
      ),
    );
  }
}
