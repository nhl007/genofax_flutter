import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/gradient_progressbar.dart';

import '../model/report_item.dart';
import '../theme/style.dart';

class NutritionReportProgress extends StatelessWidget {
  Score? score;

  NutritionReportProgress({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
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
                        "body": htmlTextStyle.copyWith(
                          fontSize: FontSize(
                            ThemeColors.textSizeSmall,
                          ),
                          fontWeight: FontWeight.bold,
                          color: ThemeColors.colorTextPrimary,
                        ),
                      },
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: ThemeColors.colorAccent,
                  )
                ],
              ),
              SizedBox(
                height: ThemeColors.marginMedium,
              ),
              GradientProgressbar(
                progress: score!.position,
              )
            ],
          );
  }
}
