import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';

class TreeNode extends StatelessWidget {
  final String text;
  final Color color;

  const TreeNode({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: MyTheme.marginMedium,
        vertical: MyTheme.marginExtraSmall,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          MyTheme.cornerRadiusRegular,
        ),
      ),
      child: Text(
        text,
        style: textStyleExtraSmall.copyWith(
          color: MyTheme.white,
        ),
      ),
    );
  }
}
