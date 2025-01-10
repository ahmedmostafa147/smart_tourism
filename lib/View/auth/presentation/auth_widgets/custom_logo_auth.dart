import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/Core/theme/app_colors.dart';
import 'package:smart_tourism/core/theme/app_text_styles.dart';

import '../../../../Core/utils/constants/images.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String greetingMessage;
  final bool showLogo;

  const AuthHeader({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.greetingMessage,
    this.showLogo = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLogo) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const _CustomLogoAuth(),
              Text(greetingMessage,
                  style: AppTextStyles.bodyLarge().copyWith(
                    fontFamily: AppTextStyles.mano,
                  )),
            ],
          ),
          SizedBox(height: 20.h),
        ],
        Text(title,
            style: AppTextStyles.h2().copyWith(
                color: AppColors.primary,
                fontFamily: AppTextStyles.blaka,
                fontSize: 30.sp)),
        Text(subtitle, style: AppTextStyles.bodyMedium()),
      ],
    );
  }
}

class _CustomLogoAuth extends StatelessWidget {
  const _CustomLogoAuth({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 100.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Image.asset(
        Assets.imagesLogo,
        fit: BoxFit.fill,
      ),
    );
  }
}
