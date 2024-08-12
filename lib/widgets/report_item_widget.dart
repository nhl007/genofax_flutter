import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/widgets/segmented_progressbar.dart';

class ReportItemWidget extends StatelessWidget {
  ReportItem reportItem;
  VoidCallback onClicked;
  int paddingExtra;

  ReportItemWidget({
    Key? key,
    required this.reportItem,
    required this.onClicked,
    required this.paddingExtra,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClicked,
      child: Padding(
        padding: EdgeInsets.only(
          top: ThemeColors.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    reportItem.name!,
                    style: textStyleSmall.copyWith(
                      color: ThemeColors.colorMenuBackground,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: ThemeColors.colorAccent,
                )
              ],
            ),
            const SizedBox(
              height: 3,
            ),
            Text(
              reportItem.group!,
              style: TextStyle(
                fontSize: ThemeColors.textSizeExtraSmall,
                color: _getColor(
                  reportItem.position!,
                  reportItem.lowMax!,
                  reportItem.averageMax!,
                ),
              ),
            ),
            SegmentedProgressbar(
              progress: reportItem.position!,
              lowMax: reportItem.lowMax!,
              averageMax: reportItem.averageMax!,
              isReversed: reportItem.isReversed!,
            ),
          ],
        ),
      ),
    );
  }

  _getColor(num position, num lowMax, num highMax) {
    if (position <= lowMax) {
      return !reportItem.isReversed!
          ? ThemeColors.colorDanger
          : ThemeColors.colorExcellent;
    } else if (lowMax < position && position <= highMax) {
      return ThemeColors.colorSuccess;
    } else {
      return !reportItem.isReversed!
          ? ThemeColors.colorExcellent
          : ThemeColors.colorDanger;
    }
  }
}
