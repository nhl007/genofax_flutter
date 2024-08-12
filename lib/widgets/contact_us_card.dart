import 'package:flutter/material.dart';
import 'package:genofax_flutter/widgets/custom_card.dart';

import '../theme/style.dart';

class ContactUsCard extends StatelessWidget {
  VoidCallback onTap;

  ContactUsCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomCard(
        backgroundColor: ThemeColors.colorWarningBackground,
        borderColor: ThemeColors.colorWarning,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Can’t find what you’re looking for? Write to us.",
              style: textStyleExtraSmall.copyWith(
                fontWeight: FontWeight.bold,
                color: ThemeColors.colorWarning,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: ThemeColors.white,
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
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
