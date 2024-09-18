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
  Future<void> onInit() async {
    super.onInit();
    _loadBiometricSetting();
    _canCheckBioMetricAuth();
  }

  Future<void> _loadBiometricSetting() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    isBiometricEnabled.value = prefs.getBool(Constants.KEY_BIOMETRIC_AUTH) ?? false;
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
      await _saveBiometricSetting(false);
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
            biometricOnly: true,
            stickyAuth: true,
            useErrorDialogs: true,
          ),
        );
        return authenticated;
      }
    } catch (e) {
      print('Biometric Error: $e');
    }
    return false;
  }
}
