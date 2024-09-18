import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';

class SegmentedProgressBarPainter extends CustomPainter {
  final num segment1End;
  final num segment2End;
  final String label1;
  final String label2;
  final String label3;
  final double segmentHeight;
  final bool isReversed;
  final ColorScheme colorScheme;

  SegmentedProgressBarPainter({
    required this.segment1End,
    required this.segment2End,
    required this.label1,
    required this.label2,
    required this.label3,
    required this.colorScheme,
    this.segmentHeight = 20.0,
    this.isReversed = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Paint for the segments
    final segmentPaint1 = Paint()..color = !isReversed ? colorScheme.colorWarning : colorScheme.colorFocus;
    final segmentPaint2 = Paint()..color = colorScheme.colorBackgroundFocus;
    final segmentPaint3 = Paint()..color = !isReversed ? colorScheme.colorFocus : colorScheme.colorWarning;

    // Draw the segments
    double segment1Width = segment1End / 100 * size.width;
    double segment2Width = (segment2End - segment1End) / 100 * size.width;
    double segment3Width = (100 - segment2End) / 100 * size.width;

    canvas.drawRect(Rect.fromLTWH(0, 0, segment1Width, segmentHeight), segmentPaint1);
    canvas.drawRect(Rect.fromLTWH(segment1Width, 0, segment2Width, segmentHeight), segmentPaint2);
    canvas.drawRect(Rect.fromLTWH(segment1Width + segment2Width, 0, segment3Width, segmentHeight), segmentPaint3);

    // Draw the labels
    final label1Painter = TextPainter(
      text: TextSpan(
        text: label1,
        style: CommonTextStyle.bodySmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w400,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    label1Painter.layout();
    label1Painter.paint(
      canvas,
      const Offset(6, 0),
    );

    final label2Painter = TextPainter(
      text: TextSpan(
        text: label2,
        style: CommonTextStyle.bodySmall.copyWith(
          color: Colors.black,
          fontWeight: FontWeight.w400,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    label2Painter.layout();
    label2Painter.paint(canvas, Offset(segment1Width + (segment2Width - label2Painter.width) / 2, 0));

    final label3Painter = TextPainter(
      text: TextSpan(
        text: label3,
        style: CommonTextStyle.bodySmall.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w400,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    label3Painter.layout();
    label3Painter.paint(
      canvas,
      Offset(
        segment1Width + segment2Width + segment3Width - label3Painter.width - 6,
        0,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
