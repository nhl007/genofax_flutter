import 'package:flutter/foundation.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:genofax_flutter/utils/variables.dart';

/// Derives the user's market from the device timezone, which lets the app pick
/// the right storefront without requesting location permission.
class CountryDetector {
  Future<void> detectCountry() async {
    String region = '';
    String city = '';

    try {
      final TimezoneInfo timezone = await FlutterTimezone.getLocalTimezone();
      final List<String> parts = timezone.identifier.split('/');
      region = parts.first.toLowerCase();
      // Identifiers such as "UTC" have no city segment.
      city = parts.length > 1 ? parts[1].toLowerCase() : '';
    } catch (error, stackTrace) {
      debugPrint('Timezone lookup failed: $error\n$stackTrace');
    }

    Variables.isUserFromAU = region.contains('australia');
    Variables.isUserFromBD = city.contains('dhaka');
    Variables.isUserFromUSA =
        !Variables.isUserFromAU && !Variables.isUserFromBD;

    if (Variables.isUserFromAU) {
      Variables.userLocale = 'au';
    } else if (Variables.isUserFromBD) {
      Variables.userLocale = 'bd';
    } else {
      Variables.userLocale = 'us';
    }
  }
}
