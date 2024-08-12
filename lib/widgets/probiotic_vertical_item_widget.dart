import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';

import '../theme/style.dart';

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
        vertical: ThemeColors.marginExtraSmall,
        horizontal: ThemeColors.marginRegular,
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
                    fontSize: ThemeColors.textSizeLarge,
                    color: ThemeColors.colorSecondary,
                  ),
                ),
              ),
              Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  color: ThemeColors.colorSafe,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(
                width: ThemeColors.marginExtraSmall,
              ),
              Text(
                probioticBacterium.result,
                textAlign: TextAlign.center,
                style: textStyleRegular.copyWith(
                  color: ThemeColors.colorSafe,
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
