import 'package:flutter/material.dart';

import '../my_theme.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  Color backgroundColor;

  CustomCard({
    super.key,
    required this.child,
    this.backgroundColor = const Color(0xFFFAFAFA),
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
        ),
        width: double.infinity,
        padding: EdgeInsets.all(
          MyTheme.marginMedium,
        ),
        child: child,
      ),
    );
  }
}
