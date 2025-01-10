import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../../../../../Core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class ForgetPasswordText extends StatelessWidget {
  const ForgetPasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: "Forget Password",
      button: true,
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () {
            context.go('/forget_password');
          },
          splashColor: AppColors.primary.withOpacity(0.1),
          highlightColor: AppColors.primary.withOpacity(0.2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text("Forget Password ?",
                  style: AppTextStyles.h3().copyWith(
                    fontFamily: AppTextStyles.mano,
                    fontSize: 16.sp,
                    color: AppColors.primary,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
