import 'package:flutter/material.dart';
import 'app_theme_light.dart';
import 'app_theme_dark.dart';

class AppTheme {
  static ThemeData light(String fontFamily) =>
      AppThemeLight.buildTheme(fontFamily);

  static ThemeData dark(String fontFamily) =>
      AppThemeDark.buildTheme(fontFamily);
}
