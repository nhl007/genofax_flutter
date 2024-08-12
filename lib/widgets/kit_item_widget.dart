import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';

import '../model/kit_info.dart';

class KitItemWidget extends StatelessWidget {
  final KitInfo kitInfo;
  final VoidCallback? onClicked;

  const KitItemWidget({Key? key, required this.kitInfo, this.onClicked})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      kitInfo.productType.name,
                      style: TextStyle(
                          fontSize: ThemeColors.textSizeExtraLarge,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Text(
                      kitInfo.code,
                      style:
                          textStyleRegular.apply(color: ThemeColors.colorTextLight),
                    )
                  ],
                ),
              ),
              Image.asset(
                "assets/icons/ic_arrow_right.png",
                color: ThemeColors.colorTextLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
