import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/nutrition_page_response.dart';
import 'package:genofax_flutter/theme/style.dart';

class SupplementItemWidget extends StatelessWidget {
  Supplement supplement;

  SupplementItemWidget({Key? key, required this.supplement}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(
        ThemeColors.marginExtraSmall,
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: ThemeColors.colorViewBackground,
            width: 1.5,
          ),
          borderRadius: const BorderRadius.all(
            Radius.circular(4),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                supplement.name,
                style: TextStyle(
                  fontSize: ThemeColors.textSizeLarge,
                  color: ThemeColors.colorSecondary,
                ),
              ),
              SizedBox(
                height: ThemeColors.marginSmall,
              ),
              Text(
                supplement.capsule_count,
                style: textStyleRegular.copyWith(
                  color: ThemeColors.colorTextLight,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
