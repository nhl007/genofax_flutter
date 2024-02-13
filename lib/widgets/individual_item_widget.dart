import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/kit_info.dart';
import 'package:genofax_flutter/my_theme.dart';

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
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: MyTheme.marginSmall,
        vertical: MyTheme.marginExtraSmall,
      ),
      child: Padding(
        padding: EdgeInsets.all(
          MyTheme.marginSmall,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Name: ${individual.name}",
                  style: TextStyle(fontSize: MyTheme.textSizeLarge, fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 2,
                ),
                Text(
                  "Relation: ${individual.relation}",
                  style: textStyleRegular.apply(color: MyTheme.colorTextLight),
                )
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: onClicked,
              child: individual.relation != "own"
                  ? Icon(
                      Icons.edit,
                      color: MyTheme.colorTextDark,
                      size: 24,
                    )
                  : Container(),
            ),
          ],
        ),
      ),
    );
  }
}
