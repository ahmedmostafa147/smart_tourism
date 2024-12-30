import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {

  static const String rubik = 'Rubik';
  static const String cairo = 'Cairo';
  static const String mano = 'Mano';
  static const String play = 'paly';
  static const String blaka = 'Blaka';
  static const String oi = 'Oi';
  const AppTextStyles._();

  // Text Styles
  static TextStyle head() => TextStyle(
        fontSize: 32.sp,
        height: 1.3.sp,
      );

  static TextStyle h1() => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
      );

  static TextStyle h2() => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      );

  static TextStyle h3() => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
      );

  static TextStyle bodyLarge() => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.normal,
      );

  static TextStyle bodyMedium() => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.normal,
      );

  static TextStyle bodySmall() => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.normal,
      );
}
