import 'package:flutter/material.dart';
import 'package:genofax_flutter/model/country.dart';

import '../my_theme.dart';

class CountryItemWidget extends StatelessWidget {
  Country country;

  CountryItemWidget({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          country.countryFlag,
          style: textStyleExtraLarge,
        ),
        Text(
          "${country.name} (${country.countryCode})",
          style: textStyleRegular.copyWith(
            color: MyTheme.colorTextDark,
          ),
        ),
        const Spacer(),
        Text(
          country.dialCode,
          style: textStyleRegular.copyWith(
            color: MyTheme.colorTextDark,
          ),
        )
      ],
    );
  }
}
