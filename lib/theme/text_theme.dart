import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'dark_colors.dart';
import 'light_colors.dart';

/// Leading is tightened as type grows: large text at body leading reads loose
/// and wastes vertical space on small Android screens.
const double _leadingHeading = 1.25;
const double _leadingTitle = 1.35;
const double _leadingBody = 1.5;

TextTheme _textTheme({
  required Color subtitle,
  required Color primary,
  required Color title,
  required Color body,
}) {
  return TextTheme(
    displayMedium: TextStyle(
      fontSize: Dimens.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: subtitle,
      height: _leadingTitle,
    ),
    displaySmall: TextStyle(
      fontSize: Dimens.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: subtitle,
      height: _leadingTitle,
    ),
    headlineLarge: TextStyle(
      fontSize: Dimens.textSizeSubHeading,
      fontWeight: FontWeight.w700,
      color: primary,
      height: _leadingHeading,
      letterSpacing: -0.2,
    ),
    headlineSmall: TextStyle(
      fontSize: Dimens.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: primary,
      height: _leadingTitle,
    ),
    titleMedium: TextStyle(
      fontSize: Dimens.textSizeRegular,
      fontWeight: FontWeight.w700,
      color: title,
      height: _leadingTitle,
    ),
    titleSmall: TextStyle(
      fontSize: Dimens.textSizeSmall,
      fontWeight: FontWeight.w700,
      color: title,
      height: _leadingTitle,
    ),
    bodyLarge: TextStyle(
      fontSize: Dimens.textSizeRegular,
      fontWeight: FontWeight.w400,
      color: body,
      height: _leadingBody,
    ),
    bodyMedium: TextStyle(
      fontSize: Dimens.textSizeSmall,
      fontWeight: FontWeight.w400,
      color: body,
      height: _leadingBody,
    ),
    bodySmall: TextStyle(
      fontSize: Dimens.textSizeExtraSmall,
      fontWeight: FontWeight.w400,
      color: body,
      height: _leadingBody,
    ),
  );
}

TextTheme get lightTextTheme => _textTheme(
      subtitle: LightColors.colorTextSubtitle,
      primary: LightColors.colorPrimary,
      title: LightColors.colorTextTitle,
      body: LightColors.colorTextBody,
    );

TextTheme get darkTextTheme => _textTheme(
      subtitle: DarkColors.colorTextSubtitle,
      primary: DarkColors.colorPrimary,
      title: DarkColors.colorTextTitle,
      body: DarkColors.colorTextBody,
    );

/// Styles for content that always sits on a dark branded surface, in either
/// theme, so they do not follow the active brightness.
class CommonTextStyle {
  static TextStyle get titleMedium => TextStyle(
        fontSize: Dimens.textSizeRegular,
        fontWeight: FontWeight.w700,
        color: DarkColors.colorTextBody,
        height: _leadingTitle,
      );

  static TextStyle get titleSmall => TextStyle(
        fontSize: Dimens.textSizeSmall,
        fontWeight: FontWeight.w700,
        color: DarkColors.colorTextBody,
        height: _leadingTitle,
      );

  static TextStyle get bodyMedium => TextStyle(
        fontSize: Dimens.textSizeSmall,
        fontWeight: FontWeight.w400,
        color: DarkColors.colorTextBody,
        height: _leadingBody,
      );

  static TextStyle get bodySmall => TextStyle(
        fontSize: Dimens.textSizeExtraSmall,
        fontWeight: FontWeight.w400,
        color: DarkColors.colorTextBody,
        height: _leadingBody,
      );

  static Style get htmlBodyMedium => Style(
        margin: Margins(
          bottom: Margin.zero(),
          left: Margin.zero(),
          top: Margin.zero(),
          right: Margin.zero(),
        ),
        padding: HtmlPaddings.zero,
        fontSize: FontSize(Dimens.textSizeSmall),
        color: DarkColors.colorTextBody,
        lineHeight: const LineHeight(_leadingBody),
      );
}
