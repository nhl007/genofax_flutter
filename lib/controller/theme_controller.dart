import 'package:flutter/material.dart';
import 'package:genofax_flutter/utils/constants.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  var themeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    loadThemeMode();
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String modeString = mode == ThemeMode.light
        ? 'light'
        : mode == ThemeMode.dark
            ? 'dark'
            : 'system';
    await prefs.setString(Constants.KEY_THEME_MODE, modeString);
  }

  Future<void> loadThemeMode() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? modeString = prefs.getString(
      Constants.KEY_THEME_MODE,
    );

    if (modeString != null) {
      switch (modeString) {
        case 'light':
          themeMode.value = ThemeMode.light;
          Get.changeThemeMode(ThemeMode.light);
          break;
        case 'dark':
          themeMode.value = ThemeMode.dark;
          Get.changeThemeMode(ThemeMode.dark);
          break;
        default:
          themeMode.value = ThemeMode.system;
          Get.changeThemeMode(ThemeMode.system);
          break;
      }
    }
  }

  void setLightTheme() {
    themeMode.value = ThemeMode.light;
    Get.changeThemeMode(ThemeMode.light);
    saveThemeMode(ThemeMode.light);
  }

  void setDarkTheme() {
    themeMode.value = ThemeMode.dark;
    Get.changeThemeMode(ThemeMode.dark);
    saveThemeMode(ThemeMode.dark);
  }

  void setSystemTheme() {
    themeMode.value = ThemeMode.system;
    Get.changeThemeMode(ThemeMode.system);
    saveThemeMode(ThemeMode.system);
  }
}
