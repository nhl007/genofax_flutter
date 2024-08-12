import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';

import '../theme/style.dart';

class BacteriaItemWidget extends StatelessWidget {
  final ProbioticBacterium probioticBacterium;

  const BacteriaItemWidget({
    Key? key,
    required this.probioticBacterium,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(ThemeColors.marginExtraSmall),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: ThemeColors.colorViewBackground,
            width: 1.5,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(4)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              SizedBox(
                height: ThemeColors.marginSmall,
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
