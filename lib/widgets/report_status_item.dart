import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/style.dart';

class ReportStatusItem extends StatelessWidget {
  ReportItem reportItem;

  ReportStatusItem({super.key, required this.reportItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: ThemeColors.marginExtraSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              reportItem.name!,
              style: textStyleSmall,
            ),
          ),
          Text(
            reportItem.group!,
            style: textStyleSmall.copyWith(
              color: _getColor(
                reportItem.position!,
                reportItem.lowMax!,
                reportItem.averageMax!,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColor(num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return !reportItem.isReversed!
          ? ThemeColors.colorDanger
          : ThemeColors.colorSecondary;
    } else if (lowMax < position && position <= averageMax) {
      return ThemeColors.colorSuccess;
    } else {
      return !reportItem.isReversed!
          ? ThemeColors.colorSecondary
          : ThemeColors.colorDanger;
    }
  }
}
