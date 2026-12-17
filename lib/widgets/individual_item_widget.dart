import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

class IndividualItemWidget extends StatelessWidget {
  final Individual individual;
  final VoidCallback? onClicked;

  const IndividualItemWidget({
    super.key,
    required this.individual,
    required this.onClicked,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(
        bottom: Dimens.marginMedium,
      ),
      child: CustomCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    individual.name,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                GestureDetector(
                  onTap: onClicked,
                  child: individual.relation != "own"
                      ? Image.asset(
                          "assets/icons/ic_edit.png",
                          width: 20,
                          height: 20,
                          color: theme.colorScheme.colorPrimary,
                        )
                      : Container(),
                ),
              ],
            ),
            const SizedBox(
              height: Dimens.marginExtraSmall,
            ),
            Text(
              individual.relation.capitalized,
              style: CommonTextStyle.bodyMedium.apply(
                color: theme.colorScheme.colorSecondary,
              ),
            )
          ],
        ),
      ),
    );
  }
}
