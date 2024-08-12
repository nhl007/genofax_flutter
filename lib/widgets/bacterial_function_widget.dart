import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/bacteria_function.dart';

class BacterialFunctionWidget extends StatelessWidget {
  final int serialNo;
  final BacteriaFunction bacterialFunction;

  const BacterialFunctionWidget({super.key, required this.serialNo, required this.bacterialFunction});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        bottom: ThemeColors.marginRegular,
      ),
      child: CustomCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$serialNo",
              style: textStyleSmall.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(
              width: ThemeColors.marginSmall,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bacterialFunction.name ?? "",
                    style: textStyleSmall.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  SizedBox(
                    height: ThemeColors.marginSmall,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: ThemeColors.marginExtraSmall,
                          ),
                          margin: const EdgeInsets.only(
                            right: 2,
                          ),
                          color: ThemeColors.colorPercentile,
                          child: Text(
                            "${bacterialFunction.score}",
                            textAlign: TextAlign.center,
                            style: textStyleSmall,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: ThemeColors.marginExtraSmall,
                          ),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          color: ThemeColors.colorPopulationMean,
                          child: Text(
                            "${bacterialFunction.populationMean}",
                            textAlign: TextAlign.center,
                            style: textStyleSmall,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: ThemeColors.marginExtraSmall,
                          ),
                          margin: const EdgeInsets.only(
                            left: 2,
                          ),
                          color: ThemeColors.colorStatus,
                          child: Text(
                            "${bacterialFunction.group}",
                            textAlign: TextAlign.center,
                            style: textStyleSmall,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: ThemeColors.marginSmall,
                  ),
                  Text(
                    bacterialFunction.description!.removeNewlinesAndExtraSpaces(),
                    style: textStyleSmall,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
