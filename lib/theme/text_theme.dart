import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'dark_colors.dart';
import 'light_colors.dart';

TextTheme get lightTextTheme {
  return TextTheme(
    displayMedium: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: LightColors.colorTextSubtitle,
      height: 1.5,
    ),
    displaySmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: LightColors.colorTextSubtitle,
      height: 1.5,
    ),
    headlineLarge: TextStyle(
      fontSize: ThemeColors.textSizeSubHeading,
      fontWeight: FontWeight.w700,
      color: LightColors.colorPrimary,
      height: 1.5,
    ),
    headlineSmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: LightColors.colorPrimary,
      height: 1.5,
    ),
    titleMedium: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: LightColors.colorTextTitle,
      height: 1.5,
    ),
    titleSmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: LightColors.colorTextTitle,
      height: 1.5,
    ),
    bodyLarge: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w400,
      color: LightColors.colorTextBody,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: LightColors.colorTextBody,
      height: 1.5,
    ),
    bodySmall: TextStyle(
      fontSize: ThemeColors.textSizeExtraSmall,
      fontWeight: FontWeight.w400,
      color: LightColors.colorTextBody,
      height: 1.5,
    ),
  );
}

TextTheme get darkTextTheme {
  return TextTheme(
    displayMedium: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextSubtitle,
      height: 1.5,
    ),
    displaySmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextSubtitle,
      height: 1.5,
    ),
    headlineLarge: TextStyle(
      fontSize: ThemeColors.textSizeSubHeading,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorPrimary,
      height: 1.5,
    ),
    headlineSmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorPrimary,
      height: 1.5,
    ),
    titleMedium: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextTitle,
      height: 1.5,
    ),
    titleSmall: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextTitle,
      height: 1.5,
    ),
    bodyLarge: TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w400,
      color: DarkColors.colorTextBody,
      height: 1.5,
    ),
    bodyMedium: TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: DarkColors.colorTextBody,
      height: 1.5,
    ),
    bodySmall: TextStyle(
      fontSize: ThemeColors.textSizeExtraSmall,
      fontWeight: FontWeight.w400,
      color: DarkColors.colorTextBody,
      height: 1.5,
    ),
  );
}

class CommonTextStyle {
  static TextStyle get titleMedium {
    return TextStyle(
      fontSize: ThemeColors.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextBody,
      height: 1.5,
    );
  }

  static TextStyle get titleSmall {
    return TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: DarkColors.colorTextBody,
      height: 1.5,
    );
  }

  static TextStyle get bodyMedium {
    return TextStyle(
      fontSize: ThemeColors.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: DarkColors.colorTextBody,
      height: 1.5,
    );
  }

  static TextStyle get bodySmall {
    return TextStyle(
      fontSize: ThemeColors.textSizeExtraSmall,
      fontWeight: FontWeight.w400,
      color: DarkColors.colorTextBody,
      height: 1.5,
    );
  }

  static Style get htmlBodyMedium {
    return Style(
      margin: Margins(
        bottom: Margin.zero(),
        left: Margin.zero(),
        top: Margin.zero(),
        right: Margin.zero(),
      ),
      padding: HtmlPaddings.zero,
      fontSize: FontSize(
        ThemeColors.textSizeSmall,
      ),
      color: DarkColors.colorTextBody,
      lineHeight: const LineHeight(1.5),
    );
  }
}
