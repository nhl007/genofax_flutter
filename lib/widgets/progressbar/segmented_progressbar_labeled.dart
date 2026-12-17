import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/progressbar/segmented_progressbar_painter.dart';

import '../../theme/text_theme.dart';

class SegmentedProgressBarLabeled extends StatefulWidget {
  final num progress;
  final num lowMax;
  final num averageMax;
  final String label1;
  final String label2;
  final String label3;
  final bool isReversed;

  const SegmentedProgressBarLabeled({
    super.key,
    required this.progress,
    required this.lowMax,
    required this.averageMax,
    required this.label1,
    required this.label2,
    required this.label3,
    this.isReversed = false,
  });

  @override
  _SegmentedProgressBarLabeledState createState() => _SegmentedProgressBarLabeledState();
}

class _SegmentedProgressBarLabeledState extends State<SegmentedProgressBarLabeled> with SingleTickerProviderStateMixin {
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
  void didUpdateWidget(covariant SegmentedProgressBarLabeled oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(begin: oldWidget.progress.toDouble(), end: widget.progress.toDouble()).animate(_controller);
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: 40,
        child: Stack(
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CustomPaint(
                  size: const Size(double.infinity, 20),
                  painter: SegmentedProgressBarPainter(
                    segment1End: widget.lowMax,
                    segment2End: widget.averageMax,
                    label1: widget.label1,
                    label2: widget.label2,
                    label3: widget.label3,
                    colorScheme: Theme.of(context).colorScheme,
                    isReversed: widget.isReversed,
                  ),
                ),
              ),
            ),
            _buildCircularIndicator(context),
          ],
        ),
      ),
      const SizedBox(
        height: Dimens.marginSmall,
      ),
      Image.asset(
        "assets/images/image_scale_indicator.png",
        color: Theme.of(context).colorScheme.colorTextBody,
      )
    ]);
  }

  Widget _buildCircularIndicator(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: (MediaQuery.of(context).size.width - 118) * (_animation.value / 100),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getColor(Theme.of(context).colorScheme).withValues(alpha: 0.60),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.colorBackgroundSecondary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _getColor(Theme.of(context).colorScheme),
                    width: 2.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    _animation.value.toStringAsFixed(0),
                    style: CommonTextStyle.bodySmall.copyWith(
                      color: Theme.of(context).colorScheme.colorHighlight,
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

  Color _getColor(ColorScheme colorScheme) {
    if (widget.progress <= widget.lowMax) {
      return !widget.isReversed ? colorScheme.colorWarning : colorScheme.colorFocus;
    } else if (widget.lowMax < widget.progress && widget.progress <= widget.averageMax) {
      return colorScheme.colorBackgroundFocus;
    } else {
      return !widget.isReversed ? colorScheme.colorFocus : colorScheme.colorWarning;
    }
  }
}
