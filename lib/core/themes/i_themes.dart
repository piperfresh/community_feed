import 'package:flutter/material.dart';

abstract class IAppTheme {
  ThemeData get themeData;

  ColorScheme get lightColorScheme;

  TextTheme get textTheme;
}
