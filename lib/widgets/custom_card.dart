import 'package:flutter/material.dart';
import '../theme/dimens.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  Color? backgroundColor;
  final Color borderColor;
  final EdgeInsetsGeometry padding;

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
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          Dimens.cornerRadiusLarge,
        ),
      ),
      elevation: Dimens.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(
              Dimens.cornerRadiusRegular,
            ),
            border: Border.all(color: borderColor, width: 0.5)),
        width: double.infinity,
        padding: padding,
        child: child,
      ),
    );
  }
}
