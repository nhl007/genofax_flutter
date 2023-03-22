import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/my_theme.dart';
import 'package:genofax_flutter/repository/faq_repository.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:package_info/package_info.dart';
import 'package:url_launcher/url_launcher.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  PackageInfo _packageInfo = PackageInfo(
    appName: Constants.APP_NAME,
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
  );

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
    _loadVersionInfo();
  }

  void _loadVersionInfo() async {
    var versionInfo = await FaqRepository().getVersionInfo();

    if (versionInfo.data?.version == _packageInfo.version) {
      _checkAuthAndNext();
    } else {
      if(versionInfo.data?.is_mandatory == true){
        showDialog<String>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) => AlertDialog(
            title: const Text('New Update Available!'),
            content: const Text('A new version is available in app store, please update this version.'),
            actions: <Widget>[
              TextButton(
                onPressed: openAppInAppStore,
                child: const Text('Update'),
              ),
            ],
          ),
        );
      } else {
        showDialog<String>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) => AlertDialog(
            title: const Text('New Update Available!'),
            content: const Text('A major version is available in app store, please update this version.'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _checkAuthAndNext();
                },
                child: const Text('Not Now'),
              ),
              TextButton(
                onPressed: openAppInAppStore,
                child: const Text('Update'),
              ),
            ],
          ),
        );
      }
    }
  }

  void _checkAuthAndNext() {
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
  }

  Future<void> _initPackageInfo() async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  @override
  Widget build(BuildContext context) {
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

  void openAppInAppStore() {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? 'com.genofax.app' : '1582401116';
      final url = Uri.parse(
        Platform.isAndroid
            ? "market://details?id=$appId"
            : "https://apps.apple.com/au/app/genofax/id1659824945",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
