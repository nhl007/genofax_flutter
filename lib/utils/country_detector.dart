import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:genofax_flutter/utils/variables.dart';

class CountryDetector {
  void detectCountry() async {
    var timeZone = await FlutterNativeTimezone.getLocalTimezone();
    var country = timeZone.split("/")[0];
    Variables.isUserFromUSA =
        country.toString().toLowerCase() == "us" || country.toString().toLowerCase().contains("america") || country.toString().toLowerCase().contains("pacific");
  }
}
