import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

class FailureSnackBar extends SnackBar {
  FailureSnackBar({
    super.key,
    required BuildContext context,
    required String title,
    required String message,
  }) : super(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          content: AwesomeSnackbarContent(
            titleTextStyle: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            messageTextStyle: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
            title: title,
            message: message,
            contentType: ContentType.failure,
          ),
        );
}
