import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';

class SegmentedProgressbar extends StatefulWidget {
  final num progress;
  final num lowMax;
  final num averageMax;
  final int segments;
  final int borders;
  final bool isReversed;

  const SegmentedProgressbar({
    super.key,
    required this.progress,
    required this.lowMax,
    required this.averageMax,
    this.isReversed = false,
    this.segments = 100,
    this.borders = 10,
  });

  @override
  _SegmentedProgressbarState createState() => _SegmentedProgressbarState();
}

class _SegmentedProgressbarState extends State<SegmentedProgressbar> with SingleTickerProviderStateMixin {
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
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Stack(
        children: [
          _buildSegmentedBar(),
          _buildBorderList(),
          _buildCircularIndicator(context),
        ],
      ),
    );
  }

  Widget _buildSegmentedBar() {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30.0), // Apply border radius to entire bar
        child: Container(
          color: ThemeColors.colorBackground, // Background color for the bar
          child: Row(
            children: List.generate(widget.segments, (index) {
              return Expanded(
                child: Container(
                  height: 14,
                  color: _getSegmentColor(index),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  BorderRadius _getBorderRadius(int index) {
    if (index == 0) {
      return const BorderRadius.only(
        topLeft: Radius.circular(30.0),
        bottomLeft: Radius.circular(30.0),
      );
    } else if (index == widget.segments - 1) {
      return const BorderRadius.only(
        topRight: Radius.circular(30.0),
        bottomRight: Radius.circular(30.0),
      );
    } else {
      return BorderRadius.zero;
    }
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
              color: _getColor().withOpacity(0.60),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: ThemeColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _getColor(),
                    width: 2.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    _animation.value.toStringAsFixed(0),
                    style: textStyleExtraSmall.copyWith(
                      color: ThemeColors.colorAccent,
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

  Color _getSegmentColor(int index) {
    double redThreshold = (widget.lowMax / 100) * widget.segments;
    double greenThreshold = (widget.averageMax / 100) * widget.segments;

    if (index < redThreshold) {
      return !widget.isReversed ? ThemeColors.colorDanger : ThemeColors.colorExcellent;
    } else if (index < greenThreshold) {
      return ThemeColors.colorSafe;
    } else {
      return !widget.isReversed ? ThemeColors.colorExcellent : ThemeColors.colorDanger;
    }
  }

  Color _getColor() {
    if (widget.progress <= widget.lowMax) {
      return !widget.isReversed ? ThemeColors.colorDanger : ThemeColors.colorExcellent;
    } else if (widget.lowMax < widget.progress && widget.progress <= widget.averageMax) {
      return ThemeColors.colorSafe;
    } else {
      return !widget.isReversed ? ThemeColors.colorExcellent : ThemeColors.colorDanger;
    }
  }

  Widget _buildBorderList() {
    return Positioned.fill(
      child: Row(
        children: List.generate(widget.borders, (index) {
          return Expanded(
            child: Container(
              height: 14,
              decoration: BoxDecoration(
                border: index != 0
                    ? const Border(
                        left: BorderSide(
                          color: Colors.white,
                          width: 1.0,
                        ),
                      )
                    : null,
              ),
            ),
          );
        }),
      ),
    );
  }
}
