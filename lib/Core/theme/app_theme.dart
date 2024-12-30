import 'package:flutter/material.dart';
import '../../injection_container.dart';
import '../services/language_cache.dart';
import 'app_theme_style.dart';

class AppTheme {
  static ThemeData light(BuildContext context) {
    final appCache = sl<AppCache>();
    final languageCode = appCache.getLanguage();
    return AppThemeLight.buildTheme(languageCode);
  }

  static ThemeData dark(BuildContext context) {
    final appCache = sl<AppCache>();
    final languageCode = appCache.getLanguage();
    return AppThemeDark.buildTheme(languageCode);
  }
}
