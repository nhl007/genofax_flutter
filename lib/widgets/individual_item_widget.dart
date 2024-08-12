import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/theme/style.dart';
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
    return Container(
      margin: EdgeInsets.only(
        bottom: ThemeColors.marginMedium,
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
                    style: textStyleSmall.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onClicked,
                  child: individual.relation != "own"
                      ? Image.asset(
                          "assets/icons/ic_edit.png",
                          width: 20,
                          height: 20,
                        )
                      : Container(),
                ),
              ],
            ),
            SizedBox(
              height: ThemeColors.marginExtraSmall,
            ),
            Text(
              individual.relation.capitalized,
              style: textStyleSmall.apply(
                color: ThemeColors.colorAverage,
              ),
            )
          ],
        ),
      ),
    );
  }
}
