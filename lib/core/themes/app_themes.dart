import 'package:community_app/core/extensions.dart';
import 'package:community_app/core/themes/i_themes.dart';
import 'package:flutter/material.dart';

class AppLightTheme implements IAppTheme {
  @override
  ColorScheme get lightColorScheme =>
      ColorScheme.fromSeed(seedColor: Colors.deepPurple).copyWith(
        brightness: Brightness.light,
        primary: const Color(0xFF2C0A84),
        onPrimary: const Color(0xFF7A5AF8),
        onPrimaryContainer: const Color(0xFF5925DC),
        secondary: const Color(0xFFEBE9FE),
        onSecondary: const Color(0xFFFFFFFF),
        surfaceContainerHighest: Colors.white.withOpacity(0.01),
        error: Colors.red,
        onError: Colors.red,
        surface: const Color(0xFFFFFFFF),
        onSurface: const Color(0xFF2E90FA),
        tertiary: Colors.black,
      );

  @override
  TextTheme get textTheme => ThemeData.light().textTheme.copyWith(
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

  @override
  ThemeData get themeData => ThemeData(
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
}
