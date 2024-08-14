import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeColors {
  /* Light theme color*/
  static Color colorPrimary = const Color(0xFF0B7C65);
  static Color colorPrimaryDark = const Color(0xFF025A48);
  static Color colorSecondary = const Color(0xFF115D59);
  static Color colorAccent = const Color(0xFF00DBB8);
  static Color colorBackground = const Color(0xFFF6FBFB);
  static Color colorButtonBackground = const Color(0xFFF0FCFF);
  static Color colorLightGray = const Color(0xFFC1C1C1);
  static Color colorMenuBackground = const Color(0xFF15282E);
  static Color colorInsightBackground = const Color(0xFFCAFFF4);
  static Color colorViewBackground = const Color(0xFFD9D9D9);
  static Color colorCardBackground = const Color(0xFFFAFAFA);
  static Color colorTagBackground = const Color(0xFFF0FCFF);
  static Color colorItemBackground = const Color(0xFFEAE9E9);
  static Color colorHintTextDark = const Color(0xFF606060);
  static Color colorBorder = const Color(0xFF7D7D7D);
  static Color colorItemDisabled = const Color(0xFFAAAAAA);

  static Color colorTextHeading = const Color(0xFF000000);
  static Color colorTextPrimary = const Color(0xFF000000);
  static Color colorTextLight = const Color(0xFF000000);
  static Color colorHintText = const Color(0xFFAAAAAA);

  static Color colorDangerBackground = const Color(0xFFFFEDE9);
  static Color colorDialogBackground = const Color(0xFFEEF8F2);
  static Color colorDisabledBackground = const Color(0xFFE2E2E2);
  static Color colorWarningBackground = const Color(0xFFFEF7EF);
  static Color colorFocusBackground = const Color(0xFFC5F5FF);
  static Color colorHighlightBackground = const Color(0xFFFEF7EF);

  static Color colorLow = const Color(0xFF00DBB8);
  static Color colorAverage = const Color(0xFF199E83);
  static Color colorHigh = const Color(0xFF115D59);

  static Color colorWarning = const Color(0xFFF2AA52);
  static Color colorSuccess = const Color(0xFF47B881);
  static Color colorError = const Color(0xFFFF0000);

  static Color colorDanger = const Color(0xFFFF0000);
  static Color colorSafe = const Color(0xFFC5F5FF);
  static Color colorExcellent = const Color(0xFF115D59);

  // Bacterial function color
  static Color colorPhylum = const Color(0xFFFAFAFA);
  static Color colorPercentile = const Color(0xFFC5F5FF);
  static Color colorPopulationMean = const Color(0xFFD7F7FF);
  static Color colorStatus = const Color(0xFFE2E2E2);

  static var phylumChartColors = [
    const Color(0xFF115D59),
    const Color(0xFF118173),
    const Color(0xFF199E83),
    const Color(0xFF47B19C),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
    const Color(0xFF75C5B5),
  ];

  /*If you are not a developer, do not change the bottom colors*/
  static Color shimmerBase = Colors.grey.shade50;
  static Color shimmerHighlighted = Colors.grey.shade200;
  static Color white = const Color.fromRGBO(255, 255, 255, 1);
  static Color lightGrey = const Color.fromRGBO(239, 239, 239, 1);
  static Color darkGrey = const Color.fromRGBO(112, 112, 112, 1);
  static Color mediumGrey = const Color.fromRGBO(132, 132, 132, 1);
  static Color mediumGrey50 = const Color.fromRGBO(132, 132, 132, .5);
  static Color grey153 = const Color.fromRGBO(153, 153, 153, 1);
  static Color fontGrey = const Color.fromRGBO(73, 73, 73, 1);
  static Color textFieldGrey = const Color.fromRGBO(209, 209, 209, 1);


  //Dark theme colors
  static Color colorBackgroundDark = const Color(0xFF1B1B1B);
  static Color colorTextPrimaryDark = const Color(0xFFFFFFFF);
  static Color colorCardBackgroundDark = const Color(0xFF333333);

  // Text size
  static double textSizeExtraSmall = 12.0;
  static double textSizeSmall = 14.0;
  static double textSizeRegular = 16.0;
  static double textSizeLarge = 18.0;
  static double textSizeExtraLarge = 20.0;

  static double textSizeSubHeading = 22.0;
  static double textSizeSubHeadingLarge = 24.0;

  static double textSizeHeadingSmall = 25.0;
  static double textSizeHeading = 30.0;
  static double textSizeHeadingLarge = 35.0;

  // Margin
  static double marginExtraSmall = 5.0;
  static double marginSmall = 10.0;
  static double marginMedium = 15.0;
  static double marginRegular = 20.0;
  static double marginLarge = 25.0;
  static double marginExtraLarge = 35.0;

  // Corner Radius
  static double cornerRadiusRegular = 6.0;
  static double cornerRadiusLarge = 8.0;

  // Elevation
  static double cardElevationRegular = 1.0;

  static double backArrowSize = 20.0;
}

TextStyle get textStyleHeading {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeHeading,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextPrimary,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleHeadingSmall {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeHeadingSmall,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextHeading,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleSubHeading {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeSubHeading,
      fontWeight: FontWeight.w500,
      color: ThemeColors.colorTextLight,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleSubHeadingLarge {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeSubHeadingLarge,
      color: ThemeColors.colorTextHeading,
      fontWeight: FontWeight.w500,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleTitle {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeExtraLarge,
      fontWeight: FontWeight.w500,
      color: ThemeColors.colorTextPrimary,
    ),
  );
}

TextStyle get textStyleSubtitle {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeLarge,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextLight,
      height: 1.5,
    ),
  );
}

TextStyle get hintTextStyle {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorHintText,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleExtraLarge {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeExtraLarge,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextPrimary,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleLarge {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeLarge,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextPrimary,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleRegular {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextLight,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleSmall {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextPrimary,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleExtraSmall {
  return GoogleFonts.lato(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeExtraSmall,
      fontWeight: FontWeight.w400,
      color: ThemeColors.colorTextPrimary,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleSmallLight {
  return GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: ThemeColors.white,
      height: 1.5,
    ),
  );
}

TextStyle get textStyleRegularLight {
  return GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w400,
      color: ThemeColors.white,
      height: 1.5,
    ),
  );
}

Style get htmlTextStyle {
  return Style(
    margin: Margins(
      bottom: Margin.zero(),
      left: Margin.zero(),
      top: Margin.zero(),
      right: Margin.zero(),
    ),
    padding: HtmlPaddings.zero,
    fontSize: FontSize(
      ThemeColors.textSizeRegular,
    ),
    color: ThemeColors.colorTextLight,
    lineHeight: const LineHeight(1.5),
  );
}
