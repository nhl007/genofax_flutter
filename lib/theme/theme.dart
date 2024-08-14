import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/style.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: ThemeColors.colorPrimary,
  canvasColor: ThemeColors.colorBackground,
  scaffoldBackgroundColor: ThemeColors.colorBackground,
  cardColor: ThemeColors.colorCardBackground,
  appBarTheme: AppBarTheme(
    backgroundColor: ThemeColors.colorBackground,
    iconTheme: const IconThemeData(
      color: Colors.white, // Set the color to white or any other light color
    ),
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(
      color: ThemeColors.colorTextPrimary,
    ),
    titleMedium: textStyleRegular.copyWith(
      fontWeight: FontWeight.w700,
    ),
    titleSmall: textStyleSmall.copyWith(
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(
      color: ThemeColors.colorTextPrimary,
    ),
    bodyMedium: textStyleSmall.copyWith(
      fontWeight: FontWeight.w400,
    ),
  ),
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: ThemeColors.colorPrimary,
  canvasColor: ThemeColors.colorBackgroundDark,
  scaffoldBackgroundColor: ThemeColors.colorBackgroundDark,
  cardColor: ThemeColors.colorCardBackgroundDark,
  appBarTheme: AppBarTheme(
    backgroundColor: ThemeColors.colorBackgroundDark,
    iconTheme: const IconThemeData(
      color: Colors.black, // Set the color to white or any other light color
    ),
  ),
  textTheme: TextTheme(
    titleLarge: textStyleRegular.copyWith(
      color: ThemeColors.colorTextPrimaryDark,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: textStyleRegular.copyWith(
      color: ThemeColors.colorTextPrimaryDark,
      fontWeight: FontWeight.w700,
    ),
    titleSmall: textStyleSmall.copyWith(
      color: ThemeColors.colorTextPrimaryDark,
      fontWeight: FontWeight.w700,
    ),
    bodyMedium: textStyleSmall.copyWith(
      color: ThemeColors.colorTextPrimaryDark,
      fontWeight: FontWeight.w400,
    ),
  ),
);
