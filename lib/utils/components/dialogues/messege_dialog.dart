import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/app_button.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';

class MessegeDialog {
  static void congratulationsDialogue(
    BuildContext context, {
    required String imageIcon,
    required String title,
    String? message,
    String? buttonText,
    required VoidCallback onTap,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        var mq = MediaQuery.of(context).size;
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              Fluttertoast.showToast(
                msg: 'Your booking is complete 🎉 Tap to return Home',
              );
            }
          },
          child: AlertDialog(
            backgroundColor: AppColors.bookedContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(mq.width * .035),
            ),
            // title:
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: mq.width * .15,
                  alignment: Alignment.center,
                  height: mq.width * .15,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(mq.width * .1)),
                  child: SvgPicture.asset(
                    imageIcon,
                    fit: BoxFit.cover,
                    height: mq.width * .15,
                    width: mq.width * .15,
                  ),
                ),
                SizedBox(height: mq.height * .02),
                AppTextPoppins(
                  text: title,
                  color: AppColors.black,
                  fontSize: AppSizer.fontSize24,
                  maxLines: 1,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: mq.height * .01),
                AppTextPoppins(
                  text: message ??
                      "Your booking has been confirmed successfully. Please check the Schedule section and your email for confirmation.",
                  maxLines: 6,
                  // color: AppColors.white,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              AppButton(
                text: buttonText ?? 'Welcome',
                onTap: onTap,
                buttonColor: AppColors.white,
                fontColor: AppColors.ornageColor,
                width: mq.width * .5,
                fontSize: AppSizer.fontSize14,
                borderColor: AppColors.ornageColor,
                borderRadiuss: mq.width * .03,
              ),
            ],
          ),
        );
      },
    );
  }

// Custom Dialogue
  static void showCustomAlertPopup({
    required BuildContext context,
    IconData? icon,
    String? title,
    String? description,
    String? onTapText,
    required void Function() onTap,
    bool isSingle = false,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        var mq = MediaQuery.of(context).size;
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(mq.width * .035),
          ),
          child: Container(
            padding: EdgeInsets.all(mq.width * .06),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(mq.width * .035),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  padding: EdgeInsets.all(mq.width * .04),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withAlpha((0.1 * 255).round()),
                    borderRadius: BorderRadius.circular(mq.width * .1),
                  ),
                  child: Icon(
                    icon ?? Icons.logout,
                    size: mq.width * .08,
                    color: AppColors.primary,
                  ),
                ),

                SizedBox(height: mq.height * .02),

                // Title
                AppTextPoppins(
                  text: title ?? "Alert",
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                  fontSize: mq.width * .05,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: mq.height * .01),

                // Description
                AppTextPoppins(
                  text: description ?? "",
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey,
                  fontSize: mq.width * .035,
                  textAlign: TextAlign.center,
                  maxLines: 5,
                ),

                SizedBox(height: mq.height * .02),

                // Buttons
                Row(
                  children: [
                    isSingle
                        ? SizedBox.shrink()
                        : Expanded(
                            child: AppButton(
                              text: "Maybe Later",
                              fontSize: mq.width * .035,
                              borderRadiuss: mq.width * .02,
                              buttonColor: AppColors.white,
                              borderColor: AppColors.ornageColor,
                              fontColor: AppColors.ornageColor,
                              onTap: () => context.pop(),
                            ),
                          ),
                    SizedBox(width: mq.width * .02),
                    Expanded(
                      child: AppButton(
                        text: onTapText ?? "Sign Up",
                        buttonColor: AppColors.ornageColor,
                        fontColor: AppColors.white,
                        fontSize: mq.width * .035,
                        borderRadiuss: mq.width * .02,
                        borderColor: AppColors.ornageColor,
                        onTap: onTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
