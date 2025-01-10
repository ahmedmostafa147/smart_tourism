import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../error/exceptions.dart';

class AppCache {
  final SharedPreferences _preferences;

  // Constructor
  AppCache(this._preferences);

  // Constants
  static const String THEME_KEY = "THEME_KEY";
  static const String LANGUAGE_KEY = "LANGUAGE_KEY";

  // Theme Methods
  Future<void> setThemeMode(ThemeMode themeMode) async {
    try {
      await _preferences.setString(THEME_KEY, themeMode.toString());
    } catch (e) {
      throw CacheException(message: "Failed to save theme preference.");
    }
  }

  ThemeMode getThemeMode() {
    try {
      final themeModeString = _preferences.getString(THEME_KEY);
      return themeModeString != null
          ? ThemeMode.values.firstWhere(
              (e) => e.toString() == themeModeString,
              orElse: () => ThemeMode.system,
            )
          : ThemeMode.system;
    } catch (e) {
      throw CacheException(message: "Failed to fetch theme preference.");
    }
  }

  // Language Methods
  Future<void> setLanguage(String languageCode) async {
    try {
      await _preferences.setString(LANGUAGE_KEY, languageCode);
    } catch (e) {
      throw CacheException(message: "Failed to save language preference.");
    }
  }

  String getLanguage() {
    try {
      final savedLanguage = _preferences.getString(LANGUAGE_KEY);
      return savedLanguage ?? 'en'; // Default to 'en' if no language is saved
    } catch (e) {
      return 'en';
    }
  }
}
