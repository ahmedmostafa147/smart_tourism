import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:smart_tourism/core/theme/app_text_styles.dart';

import '../Core/theme/app_colors.dart';

class SuccessSnackBar extends SnackBar {
  SuccessSnackBar({
    super.key,
    required BuildContext context,
    required String title,
    required String message,
  }) : super(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: AwesomeSnackbarContent(
            titleTextStyle: AppTextStyles.h3().copyWith(color: AppColors.white),
            messageTextStyle:
                AppTextStyles.bodyMedium().copyWith(color: AppColors.white),
            title: title,
            message: message,
            contentType: ContentType.success,
          ),
        );
}
