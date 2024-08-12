import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/theme/style.dart';

class BacteriaItemVerticalWidget extends StatelessWidget {
  final ProbioticBacterium bacterium;

  const BacteriaItemVerticalWidget({Key? key, required this.bacterium})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: ThemeColors.marginExtraSmall,
          horizontal: ThemeColors.marginRegular),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Text(
              bacterium.name,
              style: textStyleLarge.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Image.asset(
            bacterium.result.toLowerCase() == "poor"
                ? "assets/icons/ic_bacteria_low.png"
                : bacterium.result.toLowerCase() == "high"
                    ? "assets/icons/ic_bacteria_high.png"
                    : "assets/icons/ic_bacteria_average.png",
            width: 40,
            height: 20,
          ),
          SizedBox(
            width: 100,
            child: Text(
              bacterium.result,
              style: textStyleLarge.copyWith(
                color: bacterium.result.toLowerCase() == "poor"
                    ? ThemeColors.colorSafe
                    : bacterium.result.toLowerCase() == "high"
                        ? ThemeColors.colorSecondary
                        : ThemeColors.colorTextPrimary,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
