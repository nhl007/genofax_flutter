import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/progressbar/segmented_progressbar_painter.dart';

class SegmentedProgressBarLabeled extends StatelessWidget {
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
                    segment1End: lowMax,
                    segment2End: averageMax,
                    label1: label1,
                    label2: label2,
                    label3: label3,
                    isReversed: isReversed,
                  ),
                ),
              ),
            ),
            _buildCircularIndicator(context),
          ],
        ),
      ),
      SizedBox(
        height: MyTheme.marginSmall,
      ),
      Image.asset(
        "assets/images/image_scale_indicator.png",
      )
    ]);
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

  Color _getColor() {
    if (progress <= lowMax) {
      return !isReversed ? MyTheme.colorDanger : MyTheme.colorExcellent;
    } else if (lowMax < progress && progress <= averageMax) {
      return MyTheme.colorSafe;
    } else {
      return !isReversed ? MyTheme.colorExcellent : MyTheme.colorDanger;
    }
  }
}
