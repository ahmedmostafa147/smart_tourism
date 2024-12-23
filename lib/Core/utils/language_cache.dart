// lib/core/cache/app_cache.dart
import 'package:shared_preferences/shared_preferences.dart';

class AppCache {
  static const String THEME_KEY = "THEME_KEY";
  static const String LANGUAGE_KEY = "LANGUAGE_KEY";

  final SharedPreferences _preferences;

  AppCache(this._preferences);

  // Theme Methods
  Future<void> setDarkMode(bool isDark) async {
    await _preferences.setBool(THEME_KEY, isDark);
  }

  bool getDarkMode() {
    return _preferences.getBool(THEME_KEY) ?? false;
  }

  // Language Methods
  Future<void> setLanguage(String languageCode) async {
    await _preferences.setString(LANGUAGE_KEY, languageCode);
  }

  String getLanguage() {
    return _preferences.getString(LANGUAGE_KEY) ?? 'en';
  }
}