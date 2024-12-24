import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/Core/local_cubit/language_cubit.dart';

class AppTextStyles {
  const AppTextStyles._();
  static const String rubik = 'Rubik';
  static const String cairo = 'Cairo';
  static const String mano = 'Mano';
  static const String play = 'paly';
  static const String blaka = 'Blaka';
  static const String oi = 'Oi';

  static String _getFontFamily(BuildContext context) {
    final languageCubit = BlocProvider.of<LanguageCubit>(context);
    return languageCubit.state.languageCode == 'ar' ? cairo : rubik;
  }

  static TextStyle head(BuildContext context) => TextStyle(
        fontSize: 32.sp,
        height: 1.3.sp,
        fontFamily: mano,
      );
  static TextStyle h1(BuildContext context) => TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.bold,
        fontFamily: _getFontFamily(context),
      );

  static TextStyle h2(BuildContext context) => TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        fontFamily: _getFontFamily(context),
      );

  static TextStyle h3(BuildContext context) => TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        fontFamily: _getFontFamily(context),
      );

  static TextStyle bodyLarge(BuildContext context) => TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.normal,
        fontFamily: _getFontFamily(context),
      );

  static TextStyle bodyMedium(BuildContext context) => TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.normal,
        fontFamily: _getFontFamily(context),
      );

  static TextStyle bodySmall(BuildContext context) => TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.normal,
        fontFamily: _getFontFamily(context),
      );
}
