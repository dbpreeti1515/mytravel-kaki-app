import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';

import '../text/app_text.dart';

class WarningPopup extends StatelessWidget {
  final String title;
  final String message;
  final String? confirmText, cancelText;
  final VoidCallback onConfirm;

  const WarningPopup({
    super.key,
    required this.title,
    required this.message,
    required this.onConfirm,
    this.confirmText,
    this.cancelText,
  });

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    return AlertDialog(
      title: AppTextPoppins(
        text: title,
        fontSize: AppSizer.fontSize15,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: <Widget>[
            AppTextPoppins(
              text: message,
              fontSize: AppSizer.fontSize12,
              fontWeight: FontWeight.w500,
              color: AppColors.black.withAlpha((0.6 * 255).round()),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: AppTextPoppins(
            text: cancelText ?? "Cancel",
            fontSize: AppSizer.fontSize13,
            fontWeight: FontWeight.w500,
            color: AppColors.darkBlue,
          ),
        ),
        TextButton(
          onPressed: () {
            onConfirm();
            Navigator.of(context).pop();
          },
          child: AppTextPoppins(
            text: confirmText ?? "OK",
            fontSize: AppSizer.fontSize13,
            fontWeight: FontWeight.w500,
            color: AppColors.redColor,
          ),
        ),
      ],
    );
  }
}
