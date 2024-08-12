import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';

class ProgressbarWithText extends StatelessWidget {
  final double percentage;

  const ProgressbarWithText({Key? key, required this.percentage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final progressWidth = constraints.maxWidth * (percentage / 100);
      return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: constraints.maxWidth,
            height: 20,
            decoration: BoxDecoration(
              color: ThemeColors.colorCardBackground,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 3,
                  blurRadius: 30,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            child: Container(
              width: progressWidth,
              height: 20,
              decoration: BoxDecoration(
                color: ThemeColors.colorDisabledBackground,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Positioned(
            left: percentage > 5 ? (progressWidth / 2) - 5 : 2,
            bottom: 2,
            child: Visibility(
              visible: percentage != 0,
              child: Text(
                "${percentage.toStringAsFixed(0)}%",
                style: textStyleExtraSmall,
              ),
            ),
          ),
        ],
      );
    });
  }
}
