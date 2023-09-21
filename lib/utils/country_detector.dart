import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:genofax_flutter/utils/variables.dart';

class CountryDetector {
  void detectCountry() async {
    var timeZone = await FlutterNativeTimezone.getLocalTimezone();
    Variables.isUserFromUSA = timeZone.toString().toLowerCase().contains("us") || timeZone.toString().toLowerCase().contains("america");
  }
}
