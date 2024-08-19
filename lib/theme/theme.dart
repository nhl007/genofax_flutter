import 'package:flutter/material.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:genofax_flutter/theme/style.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dark_colors.dart';

ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: LightColors.colorTertiary,
  canvasColor: LightColors.colorBackgroundPrimary,
  scaffoldBackgroundColor: LightColors.colorBackgroundPrimary,
  cardColor: LightColors.colorBackgroundSecondary,
  appBarTheme: AppBarTheme(
    backgroundColor: LightColors.colorBackgroundPrimary,
    iconTheme: const IconThemeData(
      color: Colors.white, // Set the color to white or any other light color
    ),
  ),
  textTheme: TextTheme(
    titleMedium: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeRegular,
        fontWeight: FontWeight.w700,
        color: LightColors.colorTextTitle,
        height: 1.5,
      ),
    ),
    titleSmall: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeSmall,
        fontWeight: FontWeight.w700,
        color: LightColors.colorTextTitle,
        height: 1.5,
      ),
    ),
    bodyLarge: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeRegular,
        fontWeight: FontWeight.w400,
        color: LightColors.colorTextBody,
        height: 1.5,
      ),
    ),
    bodyMedium: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeSmall,
        fontWeight: FontWeight.w400,
        color: LightColors.colorTextBody,
        height: 1.5,
      ),
    ),
    bodySmall: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeExtraSmall,
        fontWeight: FontWeight.w400,
        color: LightColors.colorTextBody,
        height: 1.5,
      ),
    ),
  ),
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: DarkColors.colorTertiary,
  canvasColor: DarkColors.colorBackgroundPrimary,
  scaffoldBackgroundColor: DarkColors.colorBackgroundPrimary,
  cardColor: DarkColors.colorBackgroundSecondary,
  appBarTheme: AppBarTheme(
    backgroundColor: DarkColors.colorBackgroundPrimary,
    iconTheme: const IconThemeData(
      color: Colors.white, // Set the color to white or any other light color
    ),
  ),
  textTheme: TextTheme(
    titleMedium: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeRegular,
        fontWeight: FontWeight.w700,
        color: DarkColors.colorTextTitle,
        height: 1.5,
      ),
    ),
    titleSmall: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeSmall,
        fontWeight: FontWeight.w700,
        color: DarkColors.colorTextTitle,
        height: 1.5,
      ),
    ),
    bodyLarge: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeRegular,
        fontWeight: FontWeight.w400,
        color: DarkColors.colorTextBody,
        height: 1.5,
      ),
    ),
    bodyMedium: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeSmall,
        fontWeight: FontWeight.w400,
        color: DarkColors.colorTextBody,
        height: 1.5,
      ),
    ),
    bodySmall: GoogleFonts.roboto(
      textStyle: TextStyle(
        fontSize: ThemeColors.textSizeExtraSmall,
        fontWeight: FontWeight.w400,
        color: DarkColors.colorTextBody,
        height: 1.5,
      ),
    ),
  ),
);
