import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/theme/style.dart';

class SupplementItemVerticalWidget extends StatelessWidget {
  Supplement supplement;

  SupplementItemVerticalWidget({Key? key, required this.supplement})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                supplement.name,
                style: textStyleLarge.copyWith(
                  color: ThemeColors.colorSecondary,
                ),
              ),
            ),
            Text(
              supplement.capsule_count,
              style: textStyleLarge.copyWith(
                color: ThemeColors.colorTextPrimary,
              ),
            )
          ],
        ),
        SizedBox(
          height: ThemeColors.marginMedium,
        ),
        Visibility(
          visible: supplement.capsule_count.isNotEmpty,
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 0.5,
            color: ThemeColors.colorSecondary,
          ),
        ),
        SizedBox(
          height: ThemeColors.marginMedium,
        )
      ],
    );
  }
}
