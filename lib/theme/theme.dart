import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:genofax_flutter/theme/dimens.dart';
import 'package:genofax_flutter/theme/light_colors.dart';
import 'package:genofax_flutter/theme/text_theme.dart';
import 'dark_colors.dart';

/// Android infers status-bar icon colour from the AppBar background, which reads
/// `Colors.transparent` as black and paints white icons onto the light scaffold.
/// Declaring the overlay styles removes that guess. The navigation bar is left
/// transparent because Android 15+ ignores a colour there under edge-to-edge.
const SystemUiOverlayStyle lightOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.dark,
  statusBarBrightness: Brightness.light,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
);

const SystemUiOverlayStyle darkOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.light,
);

ThemeData _buildTheme({
  required Brightness brightness,
  required ColorScheme colorScheme,
  required TextTheme textTheme,
  required SystemUiOverlayStyle overlayStyle,
  required Color background,
  required Color surface,
  required Color onSurface,
  required Color outline,
}) {
  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    primaryColor: colorScheme.tertiary,
    canvasColor: background,
    scaffoldBackgroundColor: background,
    cardColor: surface,
    unselectedWidgetColor: colorScheme.tertiary,
    colorScheme: colorScheme,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      systemOverlayStyle: overlayStyle,
      iconTheme: IconThemeData(color: onSurface),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: Dimens.cardElevationRegular,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.cornerRadiusLarge),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.cornerRadiusLarge),
      ),
      titleTextStyle: textTheme.titleMedium,
      contentTextStyle: textTheme.bodyMedium,
    ),
    dividerTheme: DividerThemeData(color: outline, thickness: 0.5, space: 0),
    // Ripples on a branded surface read as grey mud; a tinted overlay keeps the
    // touch feedback on-brand.
    splashColor: colorScheme.tertiary.withValues(alpha: 0.08),
    highlightColor: colorScheme.tertiary.withValues(alpha: 0.04),
  );
}

ThemeData lightTheme = _buildTheme(
  brightness: Brightness.light,
  textTheme: lightTextTheme,
  overlayStyle: lightOverlayStyle,
  background: LightColors.colorBackgroundPrimary,
  surface: LightColors.colorBackgroundSecondary,
  onSurface: LightColors.colorTextBody,
  outline: LightColors.colorBackgroundDisabled,
  colorScheme: ColorScheme.light(
    primary: LightColors.colorPrimary,
    secondary: LightColors.colorSecondary,
    tertiary: LightColors.colorTertiary,
    tertiaryContainer: LightColors.colorBackgroundTertiary,
    inversePrimary: LightColors.colorTextInverse,
    error: LightColors.colorWarning,
  ),
);

ThemeData darkTheme = _buildTheme(
  brightness: Brightness.dark,
  textTheme: darkTextTheme,
  overlayStyle: darkOverlayStyle,
  background: DarkColors.colorBackgroundPrimary,
  surface: DarkColors.colorBackgroundSecondary,
  onSurface: DarkColors.colorTextBody,
  outline: DarkColors.colorBackgroundDisabled,
  colorScheme: ColorScheme.dark(
    primary: DarkColors.colorPrimary,
    secondary: DarkColors.colorSecondary,
    tertiary: DarkColors.colorTertiary,
    tertiaryContainer: DarkColors.colorBackgroundTertiary,
    inversePrimary: DarkColors.colorTextInverse,
    error: DarkColors.colorWarning,
  ),
);
