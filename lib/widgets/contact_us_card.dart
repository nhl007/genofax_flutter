import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../theme/style.dart';

class ContactUsCard extends StatelessWidget {
  VoidCallback onTap;

  ContactUsCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        backgroundColor: colorScheme.colorBackgroundHelp,
        borderColor: colorScheme.colorHelp,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                "Can’t find what you’re looking for? Write to us.",
                style: CommonTextStyle.bodySmall.copyWith(
                  color: colorScheme.colorHelp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: colorScheme.colorTextInverse,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(
                  ThemeColors.marginExtraSmall,
                ),
                child: Image.asset(
                  "assets/icons/ic_contact_us.png",
                  height: 15,
                  width: 15,
                  color: colorScheme.colorHelp,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
