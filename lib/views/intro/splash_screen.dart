import 'dart:async';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () async {
      var token =
          Variables.sharedPreferences.getString(Constants.KEY_AUTH_TOKEN);
      if (token == null) {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return const OnBoardingPage();
        }));
      } else {
        Variables.authToken = token;
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return const MainPage();
        }));
      }
    });
    return Container(
      color: MyTheme.colorMenuBackground,
      child: Center(
          child: Image.asset(
        "assets/images/ic_genofax.png",
        height: 156,
        width: 100,
      )),
    );
  }
}
