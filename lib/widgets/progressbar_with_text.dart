import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

class ProgressbarWithText extends StatelessWidget {
  final double percentage;

  const ProgressbarWithText({Key? key, required this.percentage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final progressWidth = constraints.maxWidth * (percentage / 100);
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: constraints.maxWidth,
              height: 20,
              decoration: BoxDecoration(
                color: theme.colorScheme.colorBackgroundSecondary,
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
                  color: theme.colorScheme.colorBackgroundDisabled,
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
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.colorPrimary,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
