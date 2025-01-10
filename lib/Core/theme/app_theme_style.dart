import 'package:flutter/material.dart';
import 'package:smart_tourism/core/theme/app_text_styles.dart';

import 'app_colors.dart';
import 'app_dimensions.dart';

class AppThemeDark {
  static ThemeData buildTheme(String languageCode) {
    return _buildTheme(
      brightness: Brightness.dark,
      backgroundColor: AppColors.darkBackground,
      textColor: AppColors.darkTextPrimary,
      surfaceColor: AppColors.darkSurfaceBackground,
      dividerColor: AppColors.darkDivider,
      languageCode: languageCode,
    );
  }
}

class AppThemeLight {
  static ThemeData buildTheme(String languageCode) {
    return _buildTheme(
      brightness: Brightness.light,
      backgroundColor: AppColors.lightBackground,
      textColor: AppColors.lightTextPrimary,
      surfaceColor: AppColors.lightSurfaceBackground,
      dividerColor: AppColors.lightDivider,
      languageCode: languageCode,
    );
  }
}

ThemeData _buildTheme({
  required Brightness brightness,
  required Color backgroundColor,
  required Color textColor,
  required Color surfaceColor,
  required Color dividerColor,
  required String languageCode,
}) {
  final String fontFamily =
      languageCode == 'ar' ? AppTextStyles.cairo : AppTextStyles.play;

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
    ),
    textTheme: ThemeData(brightness: brightness).textTheme.apply(
          bodyColor: textColor,
          displayColor: textColor,
          fontFamily: fontFamily,
        ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surfaceColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: dividerColor,
      thickness: 1,
      space: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(AppColors.primary),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          ),
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(color: textColor),
      titleTextStyle: TextStyle(
        color: textColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surfaceColor,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: textColor,
      selectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        fontFamily: fontFamily,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: textColor,
    ),
  );
}
