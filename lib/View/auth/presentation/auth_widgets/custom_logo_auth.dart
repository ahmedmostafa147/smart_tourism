import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Core/utils/constants/images.dart';

class AuthHeader extends StatelessWidget {
  final String title; // العنوان الرئيسي (مثل "REGISTER" أو "LOGIN")
  final String subtitle; // الوصف السفلي
  final String greetingMessage; // رسالة الترحيب
  final bool showLogo; // للتحكم في عرض الشعار

  const AuthHeader({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.greetingMessage,
    this.showLogo = true, // افتراضيًا يظهر الشعار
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
              Text(
                greetingMessage,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
        Text(
          title,
          style: TextStyle(
            fontSize: 25.sp,
            fontWeight: FontWeight.w200,
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

class _CustomLogoAuth extends StatelessWidget {
  const _CustomLogoAuth({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        width: 50.w,
        height: 50.h,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Image.asset(
          Assets.imagesSplashViewImage,
          height: 80.h,
        ),
      ),
    );
  }
}
