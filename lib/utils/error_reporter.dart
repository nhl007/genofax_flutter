import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Records a non-fatal error with Crashlytics, when Firebase is available.
///
/// Firebase initialisation is wrapped in a try/catch at startup (a missing or
/// malformed config file must not stop the app booting), so nothing may assume
/// `FirebaseCrashlytics.instance` is usable.
Future<void> reportError(
  Object error,
  StackTrace? stackTrace, {
  String? reason,
  bool fatal = false,
}) async {
  debugPrint('${reason ?? 'Error'}: $error\n${stackTrace ?? ''}');
  if (Firebase.apps.isEmpty) return;
  try {
    await FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      reason: reason,
      fatal: fatal,
    );
  } catch (_) {
    // Crash reporting must never itself crash the app.
  }
}
