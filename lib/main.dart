import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/controller/biometric_controller.dart';
import 'package:genofax_flutter/firebase_options.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/splash_screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'controller/theme_controller.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } else if (Platform.isIOS) {
    await Firebase.initializeApp();
  }
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Load theme mode
  final ThemeController themeController = Get.put(ThemeController());
  await themeController.loadThemeMode();

  runApp(MyApp());
  Variables.sharedPreferences = await SharedPreferences.getInstance();
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final ThemeController themeController = Get.put(ThemeController());
  final BiometricController biometricController = Get.put(BiometricController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(
      () => GetMaterialApp(
        title: Constants.APP_NAME,
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.themeMode.value,
        home: biometricController.isBiometricEnabled.value
            ? FutureBuilder(
                future: biometricController.authenticateUser(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    if (snapshot.data == true) {
                      return const SplashScreen();
                    } else {
                      return Container(
                        color: theme.canvasColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Authentication Failed',
                              style: theme.textTheme.titleMedium,
                            ),
                            SizedBox(
                              height: Dimens.marginExtraSmall,
                            ),
                            Text(
                              "Please reopen the app. and try again",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      );
                    }
                  } else {
                    return Container(
                      color: theme.canvasColor,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: theme.colorScheme.colorPrimary,
                        ),
                      ),
                    );
                  }
                },
              )
            : const SplashScreen(),
      ),
    );
  }
}
