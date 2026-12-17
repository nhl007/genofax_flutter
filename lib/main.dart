import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/dark_colors.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:genofax_flutter/controller/biometric_controller.dart';
import 'package:genofax_flutter/controller/theme_controller.dart';
import 'package:genofax_flutter/firebase_options.dart';
import 'package:genofax_flutter/theme/theme.dart';
import 'package:flutter/services.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:genofax_flutter/utils/error_reporter.dart';
import 'package:genofax_flutter/utils/variables.dart';
import 'package:genofax_flutter/views/intro/splash_screen.dart';
import 'package:genofax_flutter/views/others/biometric_failure_page.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

bool _crashReportingReady = false;

void main() {
  runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await _initialiseFirebase();
    _installErrorHandlers();

    Variables.sharedPreferences = await SharedPreferences.getInstance();

    final ThemeController themeController = Get.put(ThemeController());
    final BiometricController biometricController =
        Get.put(BiometricController());

    // Both must resolve before the first frame: the theme to avoid a flash of the
    // wrong palette, the biometric flag because the launch gate reads it
    // synchronously and would otherwise skip the lock on a slow preference read.
    await Future.wait(<Future<void>>[
      themeController.loadThemeMode(),
      biometricController.loadBiometricSetting(),
    ]);

    runApp(const MyApp());
  }, _reportFatalError);
}

Future<void> _initialiseFirebase() async {
  try {
    if (Platform.isAndroid) {
      await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform);
    } else if (Platform.isIOS) {
      await Firebase.initializeApp();
    } else {
      return;
    }
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    _crashReportingReady = true;
  } catch (error, stackTrace) {
    // A Firebase outage or a malformed config must not prevent the app starting;
    // the app degrades to no analytics/crash reporting rather than failing to launch.
    debugPrint('Firebase initialisation failed: $error\n$stackTrace');
  }
}

void _installErrorHandlers() {
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    if (_crashReportingReady) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    }
  };

  WidgetsBinding.instance.platformDispatcher.onError = (error, stackTrace) {
    _reportFatalError(error, stackTrace);
    return true;
  };
}

void _reportFatalError(Object error, StackTrace stackTrace) {
  reportError(error, stackTrace, reason: 'Unhandled error', fatal: true);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final ThemeController themeController = Get.find();
  final BiometricController biometricController = Get.find();

  /// True while the biometric prompt is on screen. The prompt itself backgrounds
  /// the app, so lifecycle events must be ignored for its duration or resuming
  /// would re-trigger authentication in a loop.
  bool _authInFlight = false;
  bool _relockOnResume = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authenticateOnLaunch();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_authInFlight) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _relockOnResume = true;
    } else if (state == AppLifecycleState.resumed && _relockOnResume) {
      _relockOnResume = false;
      _authenticateOnLaunch();
    }
  }

  Future<void> _authenticateOnLaunch() async {
    if (!biometricController.isBiometricEnabled.value) {
      Get.offAll(() => const SplashScreen());
      return;
    }

    _authInFlight = true;
    try {
      final bool isAuthenticated = await biometricController.authenticateUser();
      if (isAuthenticated) {
        Get.offAll(() => const SplashScreen());
      } else {
        Get.offAll(() => BiometricFailurePage(onRetry: _authenticateOnLaunch));
      }
    } finally {
      _authInFlight = false;
      _relockOnResume = false;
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
        builder: _applySystemChrome,
        home: _buildInitialScreen(
          themeController.themeMode.value == ThemeMode.dark,
        ),
      ),
    );
  }

  /// Applies the status/navigation bar styling and bounds text scaling for
  /// every route, including the Scaffolds that have no AppBar to infer it from.
  ///
  /// Android exposes font size and display size as two independent sliders, and
  /// the app's fixed-height inputs clip well before the OS maximum.
  Widget _applySystemChrome(BuildContext context, Widget? child) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? darkOverlayStyle : lightOverlayStyle,
      child: MediaQuery.withClampedTextScaling(
        minScaleFactor: 1.0,
        maxScaleFactor: 1.3,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }

  Widget _buildInitialScreen(bool isDark) {
    return Container(
      color: isDark
          ? DarkColors.colorBackgroundPrimary
          : LightColors.colorBackgroundPrimary,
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
