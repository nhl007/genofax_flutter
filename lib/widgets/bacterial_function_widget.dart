import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/bacteria_function.dart';

class BacterialFunctionWidget extends StatelessWidget {
  final int serialNo;
  final BacteriaFunction bacterialFunction;

  const BacterialFunctionWidget({super.key, required this.serialNo, required this.bacterialFunction});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
              style: CommonTextStyle.bodyMedium.copyWith(
                color: theme.colorScheme.colorTextBody,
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
                    bacterialFunction.name,
                    style: CommonTextStyle.bodyMedium.copyWith(
                      color: theme.colorScheme.colorTextBody,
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
                          color: theme.colorScheme.colorHighlight,
                          child: Text(
                            "${bacterialFunction.score}",
                            textAlign: TextAlign.center,
                            style: CommonTextStyle.bodyMedium.copyWith(
                              color: theme.colorScheme.colorTextInverse,
                            ),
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
                          color: theme.colorScheme.secondary,
                          child: Text(
                            "${bacterialFunction.populationMean}",
                            textAlign: TextAlign.center,
                            style: CommonTextStyle.bodyMedium.copyWith(
                              color: theme.colorScheme.colorTextInverse,
                            ),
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
                          color: theme.colorScheme.colorBackgroundDisabled,
                          child: Text(
                            bacterialFunction.group,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: ThemeColors.marginSmall,
                  ),
                  Text(
                    bacterialFunction.description.removeNewlinesAndExtraSpaces(),
                    style: theme.textTheme.bodyMedium,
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
