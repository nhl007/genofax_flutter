import 'dart:ui';

class ChartData {
  ChartData({
    required this.x,
    required this.y,
    required this.text,
    required this.pointColor,
  });

  final String x;
  final double y;
  final String text;
  final Color pointColor;
}