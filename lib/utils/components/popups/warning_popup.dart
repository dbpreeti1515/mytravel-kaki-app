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
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      actionsAlignment: MainAxisAlignment.end,
      title: AppTextPoppins(
        text: title,
        fontSize: AppSizer.fontSize15,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      ),
      content: AppTextPoppins(
        text: message,
        fontSize: AppSizer.fontSize12,
        fontWeight: FontWeight.w500,
        color: AppColors.black.withAlpha((0.6 * 255).round()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: AppTextPoppins(
            text: cancelText ?? "Cancel",
            fontSize: AppSizer.fontSize13,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
        TextButton(
          onPressed: onConfirm,
          child: AppTextPoppins(
            text: confirmText ?? "Confirm",
            fontSize: AppSizer.fontSize13,
            fontWeight: FontWeight.w500,
            color: AppColors.ornageColor,
          ),
        ),
      ],
    );
  }
}
