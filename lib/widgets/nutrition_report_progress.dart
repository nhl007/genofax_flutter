import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/gradient_progressbar.dart';

import '../model/report_item.dart';
import '../theme/dimens.dart';

class NutritionReportProgress extends StatelessWidget {
  Score? score;

  NutritionReportProgress({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return score == null
        ? Container()
        : Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Html(
                      data: score!.name,
                      style: {
                        "body": CommonTextStyle.htmlBodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.colorPrimary,
                        ),
                      },
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: colorScheme.colorHighlight,
                  )
                ],
              ),
              const SizedBox(
                height: Dimens.marginMedium,
              ),
              GradientProgressbar(
                progress: score!.position,
              )
            ],
          );
  }
}
