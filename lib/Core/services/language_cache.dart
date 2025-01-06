import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../error/exceptions.dart';

class AppCache {
  // Singleton instance
  static final AppCache _instance = AppCache._internal();
  factory AppCache() => _instance;
  AppCache._internal();

  // Constants
  static const String THEME_KEY = "THEME_KEY";
  static const String LANGUAGE_KEY = "LANGUAGE_KEY";

  // SharedPreferences instance
  SharedPreferences? _preferences;

  // Initialize SharedPreferences
  Future<void> init() async {
    try {
      _preferences = await SharedPreferences.getInstance();
    } catch (e) {
      throw CacheException(message: "Failed to initialize AppCache.");
    }
  }

  // Theme Methods
  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (_preferences == null) {
      throw CacheException(message: "AppCache not initialized.");
    }
    try {
      await _preferences!.setString(THEME_KEY, themeMode.toString());
    } catch (e) {
      throw CacheException(message: "Failed to save theme preference.");
    }
  }

  ThemeMode getThemeMode() {
    if (_preferences == null) {
      throw CacheException(message: "AppCache not initialized.");
    }
    try {
      final themeModeString = _preferences!.getString(THEME_KEY);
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
    if (_preferences == null) {
      throw CacheException(message: "AppCache not initialized.");
    }
    try {
      await _preferences!.setString(LANGUAGE_KEY, languageCode);
    } catch (e) {
      throw CacheException(message: "Failed to save language preference.");
    }
  }

  String getLanguage() {
    if (_preferences == null) {
      throw CacheException(message: "AppCache not initialized.");
    }
    try {
      final savedLanguage = _preferences!.getString(LANGUAGE_KEY);
      return savedLanguage ?? 'en'; // Default to 'en' if no language is saved
    } catch (e) {
      return 'en';
    }
  }
}
