import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/widgets/gradient_progressbar.dart';

import '../model/report_item.dart';
import '../my_theme.dart';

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
                            MyTheme.textSizeSmall,
                          ),
                          fontWeight: FontWeight.bold,
                          color: MyTheme.colorTextDark,
                        ),
                      },
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: MyTheme.colorAccent,
                  )
                ],
              ),
              SizedBox(
                height: MyTheme.marginMedium,
              ),
              GradientProgressbar(
                progress: score!.position,
              )
            ],
          );
  }
}
