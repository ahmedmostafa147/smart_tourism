import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:smart_tourism/core/theme/app_colors.dart';
import 'package:smart_tourism/core/theme/app_text_styles.dart';

class LoadingWidget extends StatelessWidget {
  final double? size;
  final String? message;
  final bool isCircular;

  const LoadingWidget({
    super.key,
    this.size = 100,
    this.message,
    this.isCircular = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: AppColors.chatBubbleSentDark,
          borderRadius: isCircular
              ? BorderRadius.circular(size! / 2)
              : BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.stretchedDots(
              size: size! * 0.25,
              color: AppColors.white,
            ),
            if (message != null)
              Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Text(message!,
                    style: AppTextStyles.bodyLarge()
                        .copyWith(fontFamily: AppTextStyles.blaka)),
              ),
          ],
        ),
      ),
    );
  }
}
