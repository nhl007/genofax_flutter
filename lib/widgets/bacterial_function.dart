import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

class BacterialFunction extends StatelessWidget {
  const BacterialFunction({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "1",
            style: textStyleSmall.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(
            width: MyTheme.marginSmall,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Firmicutes",
                  style: textStyleSmall.copyWith(
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: MyTheme.marginExtraSmall,
                        ),
                        margin: const EdgeInsets.only(
                          right: 2,
                        ),
                        color: MyTheme.colorPercentile,
                        child: Text(
                          "60",
                          textAlign: TextAlign.center,
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: MyTheme.marginExtraSmall,
                        ),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 2,
                        ),
                        color: MyTheme.colorPopulationMean,
                        child: Text(
                          "68",
                          textAlign: TextAlign.center,
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: MyTheme.marginExtraSmall,
                        ),
                        margin: const EdgeInsets.only(
                          left: 2,
                        ),
                        color: MyTheme.colorStatus,
                        child: Text(
                          "Suboptimal",
                          textAlign: TextAlign.center,
                          style: textStyleSmall,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MyTheme.marginSmall,
                ),
                Text(
                  "Members of Firmicutes produce butyrate which supports a healthy gut. An altered level of Firmicutes is associated with microbial dysbiosis.",
                  style: textStyleSmall,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
