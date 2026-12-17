import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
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
        padding: const EdgeInsets.only(
          top: Dimens.marginMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    reportItem.name!,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Theme.of(context).colorScheme.colorHighlight,
                )
              ],
            ),
            const SizedBox(
              height: 3,
            ),
            Text(
              reportItem.group!,
              style: CommonTextStyle.bodySmall.copyWith(
                color: _getColor(
                  Theme.of(context).colorScheme,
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

  _getColor(ColorScheme colorScheme, num position, num lowMax, num highMax) {
    if (position <= lowMax) {
      return !reportItem.isReversed! ? colorScheme.colorWarning : colorScheme.colorTextFocus;
    } else if (lowMax < position && position <= highMax) {
      return colorScheme.colorSuccess;
    } else {
      return !reportItem.isReversed! ? colorScheme.colorTextFocus : colorScheme.colorWarning;
    }
  }
}
