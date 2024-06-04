import 'package:flutter/material.dart';

import '../my_theme.dart';

class GradientProgressbar extends StatelessWidget {
  final num progress;

  const GradientProgressbar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Stack(
        children: [
          _buildGradientBar(),
          _buildCircularIndicator(context),
        ],
      ),
    );
  }

  Widget _buildGradientBar() {
    return Center(
      child: Container(
        height: 14,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF00DBB8), // Starting color
              Color(0xFF15282E), // Ending color
            ],
          ),
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusLarge,
          ),
        ),
      ),
    );
  }

  Widget _buildCircularIndicator(BuildContext context) {
    return Positioned(
      left: (MediaQuery.of(context).size.width - 118) * (progress / 100),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: MyTheme.colorSecondary.withOpacity(0.60),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: MyTheme.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: MyTheme.colorSecondary,
                width: 2.5,
              ),
            ),
            child: Center(
              child: Text(
                progress.toString(),
                style: textStyleExtraSmall.copyWith(
                  color: MyTheme.colorAccent,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
