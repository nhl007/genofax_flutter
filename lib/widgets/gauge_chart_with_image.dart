import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

class GaugeChartWithImages extends StatefulWidget {
  final num value;
  final String label;

  const GaugeChartWithImages({super.key, required this.value, required this.label});

  @override
  _GaugeChartWithImagesState createState() => _GaugeChartWithImagesState();
}

class _GaugeChartWithImagesState extends State<GaugeChartWithImages> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(
        seconds: 1,
      ),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: widget.value.toDouble()).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background image
        Image.asset(
          isDarkMode ? "assets/images/background_gauge_dark.png" : "assets/images/background_gauge.png",
          fit: BoxFit.contain,
          height: 200,
          width: 200,
        ),
        // Rotating needle
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.rotate(
              angle: (((86.5 * _animation.value / 100) + 50) / 100) * math.pi * 3 / 2 - math.pi * 3 / 4,
              child: Align(
                alignment: Alignment.topCenter,
                child: Image.asset(
                  'assets/images/needle.png',
                  fit: BoxFit.contain,
                  height: 170,
                  width: 170,
                ),
              ),
            );
          },
        ),
        // Label
        Positioned(
          bottom: 40,
          child: Text(
            widget.label,
            style: CommonTextStyle.bodyMedium.copyWith(
              color: theme.colorScheme.colorPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
