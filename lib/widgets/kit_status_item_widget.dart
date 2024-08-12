import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:intl/intl.dart';

import '../theme/style.dart';

class KitStatusItemWidget extends StatelessWidget {
  KitInfo kitInfo;

  KitStatusItemWidget({Key? key, required this.kitInfo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ThemeColors.marginRegular,
        vertical: ThemeColors.marginSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  color: ThemeColors.colorAccent,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(
                width: ThemeColors.marginSmall,
              ),
              Text(
                kitInfo.userRegisteredAt == null
                    ? ""
                    : DateFormat.yMMMMd().format(kitInfo.userRegisteredAt!),
                style: textStyleSmall,
              ),
            ],
          ),
          SizedBox(
            height: ThemeColors.marginSmall,
          ),
          Card(
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  elevation: 3,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: ThemeColors.marginMedium,
                          vertical: ThemeColors.marginMedium),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            kitInfo.productType.name,
                            style: textStyleTitle,
                          ),
                          SizedBox(
                            height: ThemeColors.marginExtraSmall,
                          ),
                          Text(
                            kitInfo.userRegisteredAt == null
                                ? ""
                                : "Registration Date: ${DateFormat.yMd().format(kitInfo.userRegisteredAt!)}",
                            style: textStyleRegular,
                          ),
                          Text(
                            "Sample ID: ${kitInfo.code}",
                            style: textStyleRegular,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: ThemeColors.marginMedium,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: ThemeColors.marginMedium,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Current Status",
                        style: textStyleRegular,
                      ),
                      Text(
                        kitInfo.progress,
                        style: textStyleLarge,
                      ),
                      SizedBox(
                        height: ThemeColors.marginRegular,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            kitInfo.partnerReceivedAt == null
                                ? "assets/icons/ic_kit_progress_incomplete.png"
                                : "assets/icons/ic_kit_progress_completed.png",
                            height: 40,
                            width: 40,
                          ),
                          SizedBox(
                            width: ThemeColors.marginMedium,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Receive by Genofax",
                                style: textStyleLarge,
                              ),
                              Text(
                                kitInfo.partnerReceivedAt == null
                                    ? ""
                                    : DateFormat.yMMMd()
                                        .format(kitInfo.partnerReceivedAt!),
                                style: textStyleRegular,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            kitInfo.labProcessedAt == null
                                ? "assets/icons/ic_kit_progress_incomplete.png"
                                : "assets/icons/ic_kit_progress_completed.png",
                            height: 40,
                            width: 40,
                          ),
                          SizedBox(
                            width: ThemeColors.marginMedium,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Lab processed",
                                style: textStyleLarge,
                              ),
                              Text(
                                kitInfo.labProcessedAt == null
                                    ? ""
                                    : DateFormat.yMMMd()
                                        .format(kitInfo.labProcessedAt!),
                                style: textStyleRegular,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            kitInfo.resultAnalysedAt == null
                                ? "assets/icons/ic_kit_progress_incomplete.png"
                                : "assets/icons/ic_kit_progress_completed.png",
                            height: 40,
                            width: 40,
                          ),
                          SizedBox(
                            width: ThemeColors.marginMedium,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Result analyzed",
                                style: textStyleLarge,
                              ),
                              Text(
                                kitInfo.resultAnalysedAt == null
                                    ? ""
                                    : DateFormat.yMMMd()
                                        .format(kitInfo.resultAnalysedAt!),
                                style: textStyleRegular,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            kitInfo.resultPublishedAt == null
                                ? "assets/icons/ic_kit_progress_incomplete.png"
                                : "assets/icons/ic_kit_progress_completed.png",
                            height: 40,
                            width: 40,
                          ),
                          SizedBox(
                            width: ThemeColors.marginMedium,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Recommendation complete",
                                style: textStyleLarge,
                              ),
                              Text(
                                kitInfo.resultPublishedAt == null
                                    ? ""
                                    : DateFormat.yMMMd()
                                        .format(kitInfo.resultPublishedAt!),
                                style: textStyleRegular,
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: ThemeColors.marginMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
