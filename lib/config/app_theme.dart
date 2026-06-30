import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_color.dart';

const SystemUiOverlayStyle _appSystemOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.light,
  systemNavigationBarContrastEnforced: false,
);
ThemeData getLightTheme() {
  final theme = FlexThemeData.light(
      scaffoldBackground: Colors.transparent,
      appBarStyle: FlexAppBarStyle.background,
      colors: const FlexSchemeColor(
        primary: AppColor.primary,
        secondary: Colors.white,
      ),
      primaryTextTheme: GoogleFonts.readexProTextTheme(),
      scheme: FlexScheme.blueM3,
      textTheme: GoogleFonts.readexProTextTheme(),
      fontFamily: GoogleFonts.readexPro().fontFamily,
      primary: AppColor.primary,
      colorScheme: const ColorScheme.light(
        primary: AppColor.primary,
        onPrimary: Colors.white,
        secondary: AppColor.primary,
      ));
  return theme.copyWith(
    appBarTheme: theme.appBarTheme.copyWith(
      systemOverlayStyle: _appSystemOverlayStyle,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
      ),
    ),
  );
}

ThemeData getDarkTheme() {
  final theme = FlexThemeData.dark(
      scaffoldBackground: Colors.transparent,
      appBarStyle: FlexAppBarStyle.scaffoldBackground,
      colors: const FlexSchemeColor(
        primary: AppColor.primary,
        secondary: Colors.white,
      ),
      primaryTextTheme: GoogleFonts.manropeTextTheme(),
      scheme: FlexScheme.blueM3,
      textTheme: GoogleFonts.manropeTextTheme(),
      fontFamily: GoogleFonts.manrope().fontFamily,
      primary: AppColor.primary,
      colorScheme: const ColorScheme.dark(
        primary: AppColor.primary,
        onPrimary: Colors.white,
        secondary: AppColor.primary,
      ));
  return theme.copyWith(
    appBarTheme: theme.appBarTheme.copyWith(
      systemOverlayStyle: _appSystemOverlayStyle,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
      ),
    ),
  );
}
