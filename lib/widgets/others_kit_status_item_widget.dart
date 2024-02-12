import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:intl/intl.dart';

import '../model/kit_info.dart';

class OthersKitStatusItemWidget extends StatelessWidget {
  final KitInfo kitInfo;
  final VoidCallback? onClicked;

  const OthersKitStatusItemWidget({super.key, required this.kitInfo, this.onClicked});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: MyTheme.marginSmall,
        vertical: MyTheme.marginExtraSmall,
      ),
      color: MyTheme.white,
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(
          MyTheme.marginSmall,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${kitInfo.individual.name} - ${kitInfo.code}",
              style: textStyleRegular.copyWith(
                fontWeight: FontWeight.bold,
                color: MyTheme.colorTextDark,
              ),
            ),
            Text(
              "Current status: ${kitInfo.status!.toUpperCase()}",
              style: textStyleRegular,
            ),
            Visibility(
              visible: kitInfo.userRegisteredAt != null,
              child: Text(
                kitInfo.userRegisteredAt == null
                    ? ""
                    : "Kit registered at: ${DateFormat.yMMMd().format(kitInfo.userRegisteredAt!)}",
                style: textStyleRegular,
              ),
            ),
            Visibility(
              visible: kitInfo.sentToPartnerAt != null,
              child: Text(
                kitInfo.sentToPartnerAt == null
                    ? ""
                    : "Sent to customer at: ${DateFormat.yMMMd().format(kitInfo.sentToPartnerAt!)}",
                style: textStyleRegular,
              ),
            ),
            Visibility(
              visible: kitInfo.partnerReceivedAt != null,
              child: Text(
                kitInfo.partnerReceivedAt == null
                    ? ""
                    : "Partner received at: ${DateFormat.yMMMd().format(kitInfo.partnerReceivedAt!)}",
                style: textStyleRegular,
              ),
            ),
            Visibility(
              visible: kitInfo.resultSentAt != null,
              child: Text(
                kitInfo.resultSentAt == null ? "" : "Sequence Completed at: ${DateFormat.yMMMd().format(kitInfo.resultSentAt!)}",
                style: textStyleRegular,
              ),
            ),
            Visibility(
              visible: kitInfo.resultPublishedAt != null,
              child: Text(
                kitInfo.resultPublishedAt == null
                    ? ""
                    : "Report Published at: ${DateFormat.yMMMd().format(kitInfo.resultPublishedAt!)}",
                style: textStyleRegular,
              ),
            ),
            SizedBox(
              height: MyTheme.marginSmall,
            ),
            SizedBox(
              width: double.infinity,
              child: Center(
                child: MaterialButton(
                  elevation: 0,
                  hoverElevation: 0,
                  focusElevation: 0,
                  highlightElevation: 0,
                  onPressed: onClicked,
                  color: MyTheme.colorPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  height: 40,
                  child: Text(
                    kitInfo.resultPublishedAt == null ? "Complete Questionnaire" : "Download Report",
                    style: TextStyle(
                      color: MyTheme.white,
                      fontSize: MyTheme.textSizeSmall,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
