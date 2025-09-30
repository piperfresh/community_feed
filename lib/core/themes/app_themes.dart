import 'package:community_app/core/extensions.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
      textTheme: textTheme,
      brightness: Brightness.light,
      fontFamily: 'Aeonik',
      colorScheme: lightColorScheme,
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: textTheme.bodySmall
            ?.copyWith(color: lightColorScheme.primary.withOpacity(0.32)),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.w),
            borderSide: BorderSide(
              color: lightColorScheme.primary.withOpacity(0.32),
            )),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.w),
            borderSide: BorderSide(
              color: lightColorScheme.primary.withOpacity(0.32),
            )),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.w),
            borderSide: BorderSide(
              color: lightColorScheme.primary.withOpacity(0.32),
            )),
        filled: true,
        fillColor: lightColorScheme.surface,
      ));

  static ColorScheme lightColorScheme = const ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF2C0A84),
    onPrimary: Color(0xFF7A5AF8),
    onPrimaryContainer: Color(0xFF5925DC),
    secondary: Color(0xFFEBE9FE),
    onSecondary: Color(0xFFFFFFFF),
    error: Colors.red,
    onError: Colors.red,
    surface: Colors.transparent,
    onSurface: Color(0xFF2E90FA),
    tertiary: Colors.black,
  );

  static TextTheme textTheme = TextTheme(
    titleLarge: TextStyle(
      fontWeight: FontWeight.bold,
      color: lightColorScheme.onSecondary,
      fontSize: 32.sp,
    ),
    titleSmall: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 15.sp,
        color: lightColorScheme.onSecondary,
        height: 1.2),
    bodySmall: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 15.sp,
        color: lightColorScheme.onSecondary,
        height: 1.2),
    bodyMedium: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 15.sp,
        color: lightColorScheme.primary,
        height: 1.2),
  );
}
