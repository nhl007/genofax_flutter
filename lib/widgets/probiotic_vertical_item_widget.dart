import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';

import '../my_theme.dart';

class ProbioticVerticalItemWidget extends StatelessWidget {
  ProbioticBacterium probioticBacterium;

  ProbioticVerticalItemWidget({
    Key? key,
    required this.probioticBacterium,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MyTheme.marginExtraSmall,
        horizontal: MyTheme.marginRegular,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  probioticBacterium.name,
                  maxLines: 3,
                  style: TextStyle(
                    fontSize: MyTheme.textSizeLarge,
                    color: MyTheme.colorSecondary,
                  ),
                ),
              ),
              Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  color: MyTheme.colorSafe,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(
                width: MyTheme.marginExtraSmall,
              ),
              Text(
                probioticBacterium.result,
                textAlign: TextAlign.center,
                style: textStyleRegular.copyWith(
                  color: MyTheme.colorSafe,
                ),
              )
            ],
          ),
          const Divider(
            thickness: 1.5,
          ),
        ],
      ),
    );
  }
}
