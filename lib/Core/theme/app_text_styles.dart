// lib/core/theme/app_text_styles.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const String Play = 'Play';
  static const String Rubik = 'Rubik';
  static const String Cairo = 'Cairo';
  static const String Mano = 'Mano';
  // Method to get color based on theme mode
  static Color _getTextColor(BuildContext context, bool isPrimary) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isPrimary
        ? (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary)
        : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary);
  }

  // Headlines
  static TextStyle h1(BuildContext context) => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        color: _getTextColor(context, true),
        fontFamily: Rubik,
      );

  static TextStyle h2(BuildContext context) => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        color: _getTextColor(context, true),
        fontFamily: Rubik,
      );

  static TextStyle h3(BuildContext context) => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: _getTextColor(context, true),
        fontFamily: 'Poppins',
      );

  // Body Text
  static TextStyle bodyLarge(BuildContext context) => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.normal,
        color: _getTextColor(context, true),
        fontFamily: 'Roboto',
      );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.normal,
        color: _getTextColor(context, true),
        fontFamily: 'Roboto',
      );

  static TextStyle bodySmall(BuildContext context) => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.normal,
        color: _getTextColor(context, false),
        fontFamily: 'Roboto',
      );

  // Chat Styles
  static TextStyle chatMessage(BuildContext context) => TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.normal,
        color: _getTextColor(context, true),
        fontFamily: 'Roboto',
      );

  static TextStyle timestamp(BuildContext context) => TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.normal,
        color: _getTextColor(context, false),
        fontFamily: 'Roboto',
      );
  static TextStyle Head(BuildContext context) => TextStyle(
        fontSize: 32.sp,
        height: 1.3.sp,
        fontFamily: 'Mano',
        color: _getTextColor(context, false),
      );
}
