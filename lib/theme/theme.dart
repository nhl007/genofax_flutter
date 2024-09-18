import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'dark_colors.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Roboto',
  brightness: Brightness.light,
  primaryColor: LightColors.colorTertiary,
  canvasColor: LightColors.colorBackgroundPrimary,
  scaffoldBackgroundColor: LightColors.colorBackgroundPrimary,
  cardColor: LightColors.colorBackgroundSecondary,
  unselectedWidgetColor: LightColors.colorTertiary,
  appBarTheme: AppBarTheme(
    backgroundColor: LightColors.colorBackgroundPrimary,
    iconTheme: IconThemeData(
      color: LightColors.colorTextBody, // Set the color to white or any other light color
    ),
  ),
  textTheme: lightTextTheme,
  colorScheme: ColorScheme.light(
    primary: LightColors.colorPrimary,
    secondary: LightColors.colorSecondary,
    tertiary: LightColors.colorTertiary,
    tertiaryContainer: LightColors.colorBackgroundTertiary,
    inversePrimary: LightColors.colorTextInverse,
  ),
);

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  fontFamily: 'Roboto',
  brightness: Brightness.dark,
  primaryColor: DarkColors.colorTertiary,
  canvasColor: DarkColors.colorBackgroundPrimary,
  scaffoldBackgroundColor: DarkColors.colorBackgroundPrimary,
  cardColor: DarkColors.colorBackgroundSecondary,
  unselectedWidgetColor: DarkColors.colorTertiary,
  appBarTheme: AppBarTheme(
    backgroundColor: DarkColors.colorBackgroundPrimary,
    iconTheme: IconThemeData(
      color: DarkColors.colorTextBody, // Set the color to white or any other light color
    ),
  ),
  textTheme: darkTextTheme,
  colorScheme: ColorScheme.dark(
    primary: DarkColors.colorPrimary,
    secondary: DarkColors.colorSecondary,
    tertiary: DarkColors.colorTertiary,
    tertiaryContainer: DarkColors.colorBackgroundTertiary,
    inversePrimary: DarkColors.colorTextInverse,
  ),
);
