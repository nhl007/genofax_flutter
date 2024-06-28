import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:genofax_flutter/utils/variables.dart';

class CountryDetector {
  void detectCountry() async {
    var timeZone = await FlutterNativeTimezone.getLocalTimezone();
    var country = timeZone.split("/")[0];
    var city = timeZone.split("/")[1];
    Variables.isUserFromUSA = country.toString().toLowerCase() != "australia" &&
        !country.toString().toLowerCase().contains("australia") &&
        city.toString().toLowerCase() != "dhaka" &&
        !city.toString().toLowerCase().contains("dhaka");
    Variables.isUserFromAU = country.toString().toLowerCase() == "australia" ||
        country.toString().toLowerCase().contains("australia");
    Variables.isUserFromBD = city.toString().toLowerCase() == "dhaka" ||
        city.toString().toLowerCase().contains("dhaka");

    if (Variables.isUserFromAU) {
      Variables.userRegion = "au";
    } else if (Variables.isUserFromBD) {
      Variables.userRegion = "bd";
    } else {
      Variables.userRegion = "us";
    }
  }
}
