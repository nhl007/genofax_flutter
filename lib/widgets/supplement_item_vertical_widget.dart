import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/my_theme.dart';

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
                  color: MyTheme.colorSecondary,
                ),
              ),
            ),
            Text(
              supplement.cfu.isEmpty ? "" : "${supplement.cfu} CFU",
              style: textStyleLarge.copyWith(
                color: MyTheme.colorTextDark,
              ),
            )
          ],
        ),
        SizedBox(
          height: MyTheme.marginMedium,
        ),
        Visibility(
          visible: supplement.cfu.isNotEmpty,
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 0.5,
            color: MyTheme.colorSecondary,
          ),
        ),
        SizedBox(
          height: MyTheme.marginMedium,
        )
      ],
    );
  }
}
