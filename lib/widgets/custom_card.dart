import 'package:flutter/material.dart';
import '../theme/style.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  Color? backgroundColor;
  Color borderColor;
  EdgeInsetsGeometry padding;

  CustomCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderColor = Colors.transparent,
    this.padding = const EdgeInsets.all(15.0),
  });

  @override
  Widget build(BuildContext context) {
    backgroundColor ??= Theme.of(context).cardColor;
    return Card(
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusLarge,
        ),
      ),
      elevation: ThemeColors.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(
              ThemeColors.cornerRadiusRegular,
            ),
            border: Border.all(color: borderColor, width: 0.5)),
        width: double.infinity,
        padding: padding,
        child: child,
      ),
    );
  }
}
