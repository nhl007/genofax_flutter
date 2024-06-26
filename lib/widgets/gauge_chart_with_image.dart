import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:genofax_flutter/my_theme.dart';

class GaugeChartWithImages extends StatelessWidget {
  final num value;
  final String label;

  const GaugeChartWithImages(
      {super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background image
        Image.asset(
          'assets/images/background_gauge.png',
          fit: BoxFit.contain,
          height: 200,
          width: 200,
        ),
        // Rotating needle
        Transform.rotate(
          angle: (((86.5 * value / 100) + 50) / 100) * math.pi * 3 / 2 -
              math.pi * 3 / 4,
          child: Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              'assets/images/needle.png',
              fit: BoxFit.contain,
              height: 170,
              width: 170,
            ),
          ),
        ),
        // Label
        Positioned(
          bottom: 40,
          child: Text(
            label,
            style: textStyleSmall.copyWith(
              color: MyTheme.colorSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
