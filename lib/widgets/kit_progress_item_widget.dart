import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';

class KitProgressItemWidget extends StatelessWidget {
  final KitInfo kitInfo;

  const KitProgressItemWidget({super.key, required this.kitInfo});

  @override
  Widget build(BuildContext context) {
    var popupText = "Kit sent to client";
    var progress = 30;
    var paddingExtra = 0;

    if (kitInfo.partnerReceivedAt != null) {
      progress += 10;
      popupText = "Sequencing in process";
      paddingExtra = -35;
    }
    if (kitInfo.labProcessedAt != null) {
      progress += 10;
      popupText = "Crafting your personalized report";
      paddingExtra = -105;
    }
    if (kitInfo.resultPublishedAt != null) {
      progress += 10;
      popupText = "Report Ready";
      paddingExtra = 15;
    }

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
        padding: EdgeInsets.symmetric(
          horizontal: MyTheme.marginSmall,
          vertical: MyTheme.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: MyTheme.marginSmall,
                ),
                Text(
                  "Week 1",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  "Week 4",
                  style: textStyleSmall.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  width: MyTheme.marginSmall,
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: 80,
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 18,
                      left: 15,
                      right: 15,
                    ),
                    child: LinearProgressIndicator(
                      minHeight: 5,
                      value: progress / 60,
                      backgroundColor: MyTheme.colorViewBackground,
                      valueColor: AlwaysStoppedAnimation<Color>(MyTheme.colorSecondary),
                    ),
                  ),
                  Positioned(
                    left: ((MediaQuery.of(context).size.width - 100) * (progress / 60)),
                    top: 3,
                    child: Image.asset(
                      "assets/icons/ic_dna_progress.png",
                      width: 34,
                      height: 34,
                    ),
                  ),
                  Positioned(
                    left: ((MediaQuery.of(context).size.width - (170 - paddingExtra)) * (progress / 60)),
                    top: 45,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: MyTheme.marginExtraSmall,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: MyTheme.colorTagBackground,
                        borderRadius: BorderRadius.all(
                          Radius.circular(
                            MyTheme.cornerRadiusRegular,
                          ),
                        ),
                        border: Border.all(
                          color: MyTheme.colorSecondary,
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        popupText,
                        style: textStyleSmall,
                      ),
                    ),
                  ),
                  CustomCircle(
                    position: CirclePosition.start,
                    color: MyTheme.colorSecondary,
                  ),
                  CustomCircle(
                    position: CirclePosition.end,
                    color: progress == 60 ? MyTheme.colorSecondary : MyTheme.colorViewBackground,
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

enum CirclePosition { start, end }

class CustomCircle extends StatelessWidget {
  final CirclePosition position;
  final Color color;

  const CustomCircle({super.key, required this.position, required this.color});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 13.5,
      left: position == CirclePosition.start ? 10 : null,
      right: position == CirclePosition.end ? 10 : null,
      child: Container(
        width: 14.0, // Adjust the circle size as needed
        height: 14.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color, // Adjust the circle color as needed
        ),
      ),
    );
  }
}
