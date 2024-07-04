import 'package:flutter/material.dart';
import '../my_theme.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  Color backgroundColor;
  Color borderColor;
  EdgeInsetsGeometry padding;

  CustomCard({
    super.key,
    required this.child,
    this.backgroundColor = const Color(0xFFFAFAFA),
    this.borderColor = Colors.transparent,
    this.padding = const EdgeInsets.all(15.0),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusLarge,
        ),
      ),
      elevation: MyTheme.cardElevationRegular,
      child: Container(
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(color: borderColor, width: 0.5)),
        width: double.infinity,
        padding: padding,
        child: child,
      ),
    );
  }
}
