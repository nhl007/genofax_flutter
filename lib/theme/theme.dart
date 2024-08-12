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
    bodyLarge: TextStyle(
      color: ThemeColors.colorTextPrimary,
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
    titleLarge: TextStyle(
      color: ThemeColors.colorTextPrimaryDark,
    ),
    bodyLarge: TextStyle(
      color: ThemeColors.colorTextPrimaryDark,
    ),
  ),
);
