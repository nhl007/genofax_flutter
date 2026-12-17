import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/kit_info.dart';

class OthersKitStatusItemWidget extends StatelessWidget {
  final KitInfo kitInfo;
  final VoidCallback? onClicked;

  const OthersKitStatusItemWidget({super.key, required this.kitInfo, this.onClicked});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(
        top: Dimens.marginSmall,
      ),
      child: CustomCard(
        borderColor: theme.colorScheme.colorTertiary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    kitInfo.individual.name,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                GestureDetector(
                  onTap: onClicked,
                  child: Image.asset(
                    "assets/icons/ic_arrow_down.png",
                    height: 14,
                    width: 14,
                    color: theme.colorScheme.colorHighlight,
                  ),
                )
              ],
            ),
            const SizedBox(
              height: Dimens.marginSmall,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    "Kit ID: ${kitInfo.code}",
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                Text(
                  kitInfo.progress.capitalized,
                  style: theme.textTheme.bodyMedium,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
