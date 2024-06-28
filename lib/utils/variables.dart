import 'package:shared_preferences/shared_preferences.dart';

class Variables {
  static late SharedPreferences sharedPreferences;
  static String authToken = "";
  static bool hasKit = false;
  static bool hasReport = false;
  static bool isUserFromUSA = true;
  static bool isUserFromBD = false;
  static bool isUserFromAU = false;
  static String userRegion = "us";
}
