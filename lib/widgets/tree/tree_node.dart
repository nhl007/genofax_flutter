import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';

class TreeNode extends StatelessWidget {
  final String text;
  final Color color;

  const TreeNode({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.marginMedium,
        vertical: Dimens.marginExtraSmall,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(
          Dimens.cornerRadiusRegular,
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
