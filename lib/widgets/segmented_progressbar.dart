import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';

class SegmentedProgressbar extends StatelessWidget {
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
          color: MyTheme.colorBackground, // Background color for the bar
          child: Row(
            children: List.generate(segments, (index) {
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
    } else if (index == segments - 1) {
      return const BorderRadius.only(
        topRight: Radius.circular(30.0),
        bottomRight: Radius.circular(30.0),
      );
    } else {
      return BorderRadius.zero;
    }
  }

  Widget _buildCircularIndicator(BuildContext context) {
    return Positioned(
      left: (MediaQuery.of(context).size.width - 118) * (progress / 100),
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
              color: MyTheme.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: _getColor(),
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

  Color _getSegmentColor(int index) {
    double redThreshold = (lowMax / 100) * segments;
    double greenThreshold = (averageMax / 100) * segments;

    if (index < redThreshold) {
      return !isReversed ? MyTheme.colorDanger : MyTheme.colorExcellent;
    } else if (index < greenThreshold) {
      return MyTheme.colorSafe;
    } else {
      return !isReversed ? MyTheme.colorExcellent : MyTheme.colorDanger;
    }
  }

  Color _getColor() {
    if (progress <= lowMax) {
      return !isReversed ? MyTheme.colorDanger : MyTheme.colorExcellent;
    } else if (lowMax < progress && progress <= averageMax) {
      return MyTheme.colorSafe;
    } else {
      return !isReversed ? MyTheme.colorExcellent : MyTheme.colorDanger;
    }
  }

  Widget _buildBorderList() {
    return Positioned.fill(
      child: Row(
        children: List.generate(borders, (index) {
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
