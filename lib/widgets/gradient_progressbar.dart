import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

import '../theme/dimens.dart';

class GradientProgressbar extends StatefulWidget {
  final num progress;

  const GradientProgressbar({super.key, required this.progress});

  @override
  _GradientProgressbarState createState() => _GradientProgressbarState();
}

class _GradientProgressbarState extends State<GradientProgressbar> with SingleTickerProviderStateMixin {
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

    _animation = Tween<double>(begin: 0, end: widget.progress.toDouble()).animate(_controller)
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
  void didUpdateWidget(covariant GradientProgressbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(begin: oldWidget.progress.toDouble(), end: widget.progress.toDouble()).animate(_controller);
      _controller.forward(from: 0);
    }
  }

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
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Container(
        height: 14,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colorScheme.colorHighlight, // Starting color
              colorScheme.colorPrimary, // Ending color
            ],
          ),
          borderRadius: BorderRadius.circular(
            Dimens.cornerRadiusLarge,
          ),
        ),
      ),
    );
  }

  Widget _buildCircularIndicator(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: (MediaQuery.of(context).size.width - 118) * (_animation.value / 100),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: theme.colorScheme.colorFocus.withValues(alpha: 0.60),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: theme.colorScheme.colorBackgroundSecondary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: theme.colorScheme.colorFocus,
                    width: 2.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    _animation.value.toStringAsFixed(0),
                    style: CommonTextStyle.bodySmall.copyWith(
                      color: theme.colorScheme.colorTextSuccess,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
