import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

class KitProgressItemWidget extends StatelessWidget {
  final KitInfo kitInfo;

  const KitProgressItemWidget({super.key, required this.kitInfo});

  @override
  Widget build(BuildContext context) {
    var popupText = "Kit sent to client";
    var progress = 30;
    var paddingExtra = 0;

    if (kitInfo.partnerReceivedAt != null) {
      progress = 40;
      popupText = "Sequencing in process";
      paddingExtra = -35;
    }
    if (kitInfo.labProcessedAt != null) {
      progress = 50;
      popupText = "Report preparing";
      paddingExtra = 0;
    }
    if (kitInfo.resultPublishedAt != null) {
      progress = 60;
      popupText = "Report ready";
      paddingExtra = 5;
    }

    return CustomCard(
      padding: EdgeInsets.symmetric(
        horizontal: ThemeColors.marginSmall,
        vertical: ThemeColors.marginMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: ThemeColors.marginSmall,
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
                width: ThemeColors.marginSmall,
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
                    backgroundColor: ThemeColors.colorViewBackground,
                    valueColor: AlwaysStoppedAnimation<Color>(ThemeColors.colorSecondary),
                  ),
                ),
                Positioned(
                  left: ((MediaQuery.of(context).size.width - 102) * (progress / 60)),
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
                      horizontal: ThemeColors.marginExtraSmall,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: ThemeColors.colorTagBackground,
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          ThemeColors.cornerRadiusRegular,
                        ),
                      ),
                      border: Border.all(
                        color: ThemeColors.colorSecondary,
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
                  color: ThemeColors.colorSecondary,
                ),
                CustomCircle(
                  position: CirclePosition.end,
                  color: progress == 60 ? ThemeColors.colorSecondary : ThemeColors.colorViewBackground,
                ),
              ],
            ),
          ),
        ],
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
