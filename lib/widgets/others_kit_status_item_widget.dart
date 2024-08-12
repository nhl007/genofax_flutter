import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:genofax_flutter/utils/extensions.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../model/kit_info.dart';

class OthersKitStatusItemWidget extends StatelessWidget {
  final KitInfo kitInfo;
  final VoidCallback? onClicked;

  const OthersKitStatusItemWidget(
      {super.key, required this.kitInfo, this.onClicked});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: ThemeColors.marginSmall,
      ),
      child: CustomCard(
        borderColor: ThemeColors.colorSecondary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    kitInfo.individual.name,
                    style: textStyleSmall.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onClicked,
                  child: Image.asset(
                    "assets/icons/ic_arrow_down.png",
                    height: 14,
                    width: 14,
                    color: ThemeColors.colorAccent,
                  ),
                )
              ],
            ),
            SizedBox(
              height: ThemeColors.marginSmall,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    "Kit ID: ${kitInfo.code}",
                    style: textStyleSmall,
                  ),
                ),
                Text(
                  kitInfo.progress.capitalized,
                  style: textStyleSmall,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
