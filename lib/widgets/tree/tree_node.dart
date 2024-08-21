import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';

class TreeNode extends StatelessWidget {
  final String text;
  final Color color;

  const TreeNode({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ThemeColors.marginMedium,
        vertical: ThemeColors.marginExtraSmall,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          ThemeColors.cornerRadiusRegular,
        ),
      ),
      child: Text(
        text,
        style: CommonTextStyle.bodySmall.copyWith(
          color: Colors.white,
        ),
      ),
    );
  }
}
