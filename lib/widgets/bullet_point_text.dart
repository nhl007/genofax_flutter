import 'package:flutter/material.dart';

class BulletPointText extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;

  const BulletPointText(
      {super.key, required this.text, required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '  •  ',
          style: textStyle,
        ),
        Expanded(
          child: Text(
            text,
            style: textStyle,
          ),
        ),
      ],
    );
  }
}
