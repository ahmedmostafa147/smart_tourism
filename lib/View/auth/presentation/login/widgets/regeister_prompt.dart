import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/Core/theme/app_colors.dart';
import 'package:smart_tourism/core/theme/app_text_styles.dart';

class RegisterPrompt extends StatelessWidget {
  const RegisterPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: "Register",
      button: true,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () {
            context.go('/register');
          },
          splashColor: AppColors.primary.withOpacity(0.1),
          highlightColor: AppColors.primary.withOpacity(0.2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account ?",
                style: AppTextStyles.h3().copyWith(
                  fontFamily: AppTextStyles.mano,
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(width: 5),
              Text(
                "Register",
                style: AppTextStyles.h3().copyWith(
                  fontFamily: AppTextStyles.blaka,
                  fontSize: 16.sp,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
