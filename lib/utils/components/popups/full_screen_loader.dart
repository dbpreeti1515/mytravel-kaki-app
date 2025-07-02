import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../buttons/app_button.dart';
import '../text/app_text.dart';
import '../../constants/app_colors.dart';

class FullScreenLoader {
  static void openLoadingDialog(
      BuildContext context, String text, String animation) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false, // Disable the poping with the back button
        child: Container(
          color: AppColors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              const SizedBox(height: 250),
              AnimationLoaderWidget(text: text, animation: animation),
            ],
          ),
        ),
      ),
    );
  }

  // Stop the currently open loading dialog
  // This method dosen't return anything
  static stopLoading() {
    Navigator.of(Get.overlayContext!).pop();
  }
}

class AnimationLoaderWidget extends StatelessWidget {
  final String text;
  final String animation;
  final bool? showAction;
  final String? actionText;
  final VoidCallback? onActionTapped;
  const AnimationLoaderWidget({
    super.key,
    required this.text,
    required this.animation,
    this.showAction,
    this.actionText,
    this.onActionTapped,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Center(
      child: Column(
        children: [
          // Lottie.asset(animation, width: width * 0.8),
          SizedBox(height: height * 0.02),
          AppTextLato(
            text: text,
            fontSize: width * 0.05,
          ),
          SizedBox(height: height * 0.02),
          showAction ?? false
              ? SizedBox(
                  width: width * 0.5,
                  child: CustomBorderButton(
                    borderColor: AppColors.black.withOpacity(0.4),
                    fontColor: AppColors.black.withOpacity(0.8),
                    borderRadiuss: 200,
                    fontSize: width * 0.032,
                    vspacing: height * 0.015,
                    text: actionText!,
                    onTap: onActionTapped!,
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
