import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';

import '../theme/style.dart';

class TopBacteriaItem extends StatelessWidget {
  final ProbioticBacterium bacterium;

  const TopBacteriaItem({super.key, required this.bacterium});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: ThemeColors.marginExtraSmall,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              bacterium.name,
              style: textStyleSmall.copyWith(
                fontWeight: FontWeight.w400,
                color: ThemeColors.colorSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.18,
            child: Text(
              bacterium.result,
              style: textStyleSmall.copyWith(
                fontWeight: FontWeight.w400,
                color: ThemeColors.colorSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
