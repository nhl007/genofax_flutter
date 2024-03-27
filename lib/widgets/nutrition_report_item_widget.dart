import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: MyTheme.marginLarge,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    reportItem.name,
                    style: textStyleSubHeadingLarge,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                )
              ],
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            Html(
              data: reportItem.description,
              style: {
                "body": htmlTextStyle.copyWith(
                  maxLines: 4,
                  fontSize: FontSize(
                    MyTheme.textSizeRegular,
                  ),
                ),
              },
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Html(
              data: reportItem.scores[0].name,
              style: {
                "body": htmlTextStyle.copyWith(
                  maxLines: 4,
                  fontSize: FontSize(
                    MyTheme.textSizeExtraLarge,
                  ),
                  color: MyTheme.colorTextDark,
                ),
              },
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            Container(
              decoration: BoxDecoration(
                  color: MyTheme.colorTextHeading, borderRadius: const BorderRadius.all(Radius.circular(4))),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Text(
                  "${reportItem.scores[0].position}%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: MyTheme.textSizeRegular,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            LinearPercentIndicator(
              padding: EdgeInsets.zero,
              width: MediaQuery.of(context).size.width * 0.9,
              animation: true,
              lineHeight: 10.0,
              barRadius: const Radius.circular(8),
              percent: reportItem.scores[0].position / 100,
              progressColor: Colors.black,
            ),
            SizedBox(
              height: MyTheme.marginRegular,
            ),
            Html(
              data: reportItem.scores[1].name,
              style: {
                "body": htmlTextStyle.copyWith(
                  maxLines: 4,
                  fontSize: FontSize(
                    MyTheme.textSizeExtraLarge,
                  ),
                  color: MyTheme.colorTextDark,
                ),
              },
            ),
            SizedBox(
              height: MyTheme.marginExtraSmall,
            ),
            Container(
              decoration: BoxDecoration(
                  color: MyTheme.colorTextHeading, borderRadius: const BorderRadius.all(Radius.circular(4))),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Text(
                  "${reportItem.scores[1].position}%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: MyTheme.textSizeRegular,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            LinearPercentIndicator(
              padding: EdgeInsets.zero,
              width: MediaQuery.of(context).size.width * 0.9,
              animation: true,
              lineHeight: 10.0,
              barRadius: const Radius.circular(8),
              percent: reportItem.scores[1].position / 100,
              progressColor: Colors.black,
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: SizedBox(
                height: MyTheme.marginRegular,
              ),
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: Html(
                data: reportItem.scores.length == 3 ? reportItem.scores[2].name : "",
                style: {
                  "body": htmlTextStyle.copyWith(
                    maxLines: 4,
                    fontSize: FontSize(
                      MyTheme.textSizeExtraLarge,
                    ),
                    color: MyTheme.colorTextDark,
                  ),
                },
              ),
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: SizedBox(
                height: MyTheme.marginExtraSmall,
              ),
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: Container(
                decoration: BoxDecoration(
                    color: MyTheme.colorTextHeading, borderRadius: const BorderRadius.all(Radius.circular(4))),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Text(
                    "${reportItem.scores.length == 3 ? reportItem.scores[2].position : 0}%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: MyTheme.textSizeRegular,
                    ),
                  ),
                ),
              ),
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: SizedBox(
                height: MyTheme.marginSmall,
              ),
            ),
            Visibility(
              visible: reportItem.scores.length == 3,
              child: LinearPercentIndicator(
                padding: EdgeInsets.zero,
                width: MediaQuery.of(context).size.width * 0.9,
                animation: true,
                lineHeight: 10.0,
                barRadius: const Radius.circular(8),
                percent: reportItem.scores.length == 3 ? reportItem.scores[2].position / 100 : 0.2,
                progressColor: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
