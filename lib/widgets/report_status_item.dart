import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/report_item.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

class ReportStatusItem extends StatelessWidget {
  ReportItem reportItem;

  ReportStatusItem({super.key, required this.reportItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        bottom: Dimens.marginExtraSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              reportItem.name!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            reportItem.group!,
            style: CommonTextStyle.bodyMedium.copyWith(
              color: _getColor(
                Theme.of(context).colorScheme,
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

  Color _getColor(ColorScheme colorScheme, num position, num lowMax, num averageMax) {
    if (position <= lowMax) {
      return !reportItem.isReversed!
          ? colorScheme.colorWarning
          : colorScheme.colorTextFocus;
    } else if (lowMax < position && position <= averageMax) {
      return colorScheme.colorSuccess;
    } else {
      return !reportItem.isReversed!
          ? colorScheme.colorTextFocus
          : colorScheme.colorWarning;
    }
  }
}
