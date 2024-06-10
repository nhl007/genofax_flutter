import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/my_theme.dart';

class ReportStatusItem extends StatelessWidget {
  ReportItem reportItem;

  ReportStatusItem({super.key, required this.reportItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MyTheme.marginExtraSmall,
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
          ? MyTheme.colorDanger
          : MyTheme.colorSecondary;
    } else if (lowMax < position && position <= averageMax) {
      return MyTheme.colorSuccess;
    } else {
      return !reportItem.isReversed!
          ? MyTheme.colorSecondary
          : MyTheme.colorDanger;
    }
  }
}
