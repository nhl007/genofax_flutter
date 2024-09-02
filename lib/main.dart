import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dark_colors.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:genofax_flutter/controller/biometric_controller.dart';
import 'package:genofax_flutter/controller/theme_controller.dart';
import 'package:genofax_flutter/firebase_options.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/theme.dart';
import 'package:genofax_flutter/utils/color_extension.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/splash_screen.dart';
import 'package:genofax_flutter/views/others/biometric_failure_page.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase initialization
  if (Platform.isAndroid) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } else if (Platform.isIOS) {
    await Firebase.initializeApp();
  }

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Initialize ThemeController and BiometricController with GetX
  final ThemeController themeController = Get.put(ThemeController());
  final BiometricController biometricController = Get.put(BiometricController());

  // Load shared preferences and theme mode
  Variables.sharedPreferences = await SharedPreferences.getInstance();
  await themeController.loadThemeMode();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final ThemeController themeController = Get.find();
  final BiometricController biometricController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authenticateOnLaunch();
    });
  }

  // Function to handle authentication logic
  Future<void> _authenticateOnLaunch() async {
    bool isBiometricEnabled = biometricController.isBiometricEnabled.value;

    // If biometric is enabled, authenticate the user
    if (isBiometricEnabled) {
      bool isAuthenticated = await biometricController.authenticateUser();

      if (isAuthenticated) {
        // If authenticated, go to the home screen (SplashScreen)
        Get.offAll(() => const SplashScreen());
      } else {
        // If authentication fails, go to BiometricFailurePage
        Get.offAll(() => BiometricFailurePage(
              onRetry: _authenticateOnLaunch,
            ));
      }
    } else {
      // If biometric is not enabled, directly show SplashScreen
      Get.offAll(() => const SplashScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        title: Constants.APP_NAME,
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.themeMode.value,
        home: _buildInitialScreen(themeController.themeMode.value == ThemeMode.dark),
      ),
    );
  }

  // Function to build the initial loading screen
  Widget _buildInitialScreen(bool isDark) {
    return Container(
      color: isDark ? DarkColors.colorBackgroundPrimary : LightColors.colorBackgroundPrimary,
      child: Center(
        child: Image.asset(
          "assets/images/ic_genofax.png",
          height: 156,
          width: 100,
          color: isDark ? DarkColors.colorPrimary : LightColors.colorPrimary,
        ),
      ),
    );
  }
}
