import 'package:flutter/material.dart';

import '../my_theme.dart';

class ContactUsCard extends StatelessWidget {
  VoidCallback onTap;

  ContactUsCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: MyTheme.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            MyTheme.cornerRadiusLarge,
          ),
        ),
        elevation: MyTheme.cardElevationRegular,
        child: Container(
          decoration: BoxDecoration(
            color: MyTheme.colorWarningBackground,
            borderRadius: BorderRadius.circular(
              MyTheme.cornerRadiusRegular,
            ),
            border: Border.all(
              color: MyTheme.colorWarning,
              width: 0.5,
            ),
          ),
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: MyTheme.marginSmall,
            vertical: MyTheme.marginMedium,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Can’t find what you’re looking for? Write to us.",
                style: textStyleExtraSmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: MyTheme.colorWarning,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: MyTheme.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.all(
                    MyTheme.marginExtraSmall,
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
      ),
    );
  }
}
