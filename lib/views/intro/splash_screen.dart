import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/repository/others_repository.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/country_detector.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/onboarding_page.dart';
import 'package:genofax_flutter/views/main/main_page.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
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
    CountryDetector().detectCountry();
    _initPackageInfo();
    _checkConnection();
  }

  void _checkConnection() async {
    final bool isConnected = await InternetConnectionChecker().hasConnection;

    if (isConnected) {
      _loadVersionInfo();
    } else if (context.mounted) {
      _showNoInternetDialog(context);
    }
  }

  void _showNoInternetDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(0),
          child: Container(
            color: theme.colorScheme.colorBackgroundSecondary,
            constraints: const BoxConstraints.expand(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/icons/ic_no_internet.png",
                  height: 200,
                  width: 200,
                ),
                SizedBox(
                  height: Dimens.marginRegular,
                ),
                Text(
                  "No Internet Connection",
                  style: theme.textTheme.headlineLarge,
                ),
                SizedBox(
                  height: Dimens.marginRegular,
                ),
                MaterialButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _checkConnection();
                  },
                  color: theme.colorScheme.colorPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  height: 45,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimens.marginSmall,
                    ),
                    child: Text(
                      "Tap to Retry",
                      style: CommonTextStyle.titleSmall.copyWith(
                        color: theme.colorScheme.colorTextInverse,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void _loadVersionInfo() async {
    var versionInfo = await OthersRepository().getVersionInfo();

    if (versionInfo.data!.versionCode <= int.parse(_packageInfo.buildNumber)) {
      _checkAuthAndNext();
    } else {
      if (versionInfo.data?.isMandatory == true && context.mounted) {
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
      } else if (context.mounted) {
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
    var token = Variables.sharedPreferences.getString(Constants.KEY_AUTH_TOKEN);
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
    final theme = Theme.of(context);
    return Container(
      color: theme.colorScheme.colorBackgroundPrimary,
      child: Center(
        child: Image.asset(
          "assets/images/ic_genofax.png",
          height: 156,
          width: 100,
          color: theme.colorScheme.colorPrimary,
        ),
      ),
    );
  }

  void openAppInAppStore() {
    if (Platform.isAndroid || Platform.isIOS) {
      final appId = Platform.isAndroid ? 'com.genofax.app' : '1582401116';
      final url = Uri.parse(
        Platform.isAndroid ? "market://details?id=$appId" : "https://apps.apple.com/au/app/genofax/id1659824945",
      );
      launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }
}
