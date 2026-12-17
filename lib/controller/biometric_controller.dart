import 'package:flutter/foundation.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BiometricController extends GetxController {
  final LocalAuthentication _auth = LocalAuthentication();
  var isBiometricEnabled = false.obs;
  var isBiometricSupported = false.obs;
  var isAuthenticating = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadBiometricSetting();
    _canCheckBioMetricAuth();
  }

  /// Awaited during startup so the launch gate never reads a stale `false`.
  Future<void> loadBiometricSetting() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isBiometricEnabled.value =
        prefs.getBool(Constants.KEY_BIOMETRIC_AUTH) ?? false;
  }

  Future<void> _saveBiometricSetting(bool enabled) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(Constants.KEY_BIOMETRIC_AUTH, enabled);
    isBiometricEnabled.value = enabled;
  }

  Future<void> toggleBiometric(bool enabled) async {
    if (isAuthenticating.value) return;
    if (enabled) {
      isAuthenticating.value = true;
      bool authenticated = await authenticateUser();
      isAuthenticating.value = false;

      if (authenticated) {
        await _saveBiometricSetting(true);
      } else {
        Get.snackbar(
          'Authentication Failed',
          'Unable to authenticate using biometrics. Please try again.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } else {
      isAuthenticating.value = true;
      final bool authenticated = await authenticateUser();
      isAuthenticating.value = false;

      if (authenticated) {
        await _saveBiometricSetting(false);
      } else {
        Get.snackbar(
          'Authentication Failed',
          'Authenticate to turn the app lock off.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }

  void _canCheckBioMetricAuth() async {
    isBiometricSupported.value = await _auth.canCheckBiometrics;
  }

  Future<bool> authenticateUser() async {
    try {
      bool canCheckBiometrics = await _auth.canCheckBiometrics;
      bool isBiometricSupported = await _auth.isDeviceSupported();

      if (canCheckBiometrics || isBiometricSupported) {
        bool authenticated = await _auth.authenticate(
          localizedReason: 'Please authenticate to enable the app lock',
          options: const AuthenticationOptions(
            biometricOnly: false,
            stickyAuth: true,
            useErrorDialogs: true,
          ),
        );
        return authenticated;
      }
    } catch (error, stackTrace) {
      debugPrint('Biometric authentication failed: $error\n$stackTrace');
    }
    return false;
  }
}
