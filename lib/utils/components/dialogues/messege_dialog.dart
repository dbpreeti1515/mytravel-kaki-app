import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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
        return AlertDialog(
          // backgroundColor: AppColors.ornageColor.withAlpha((0.8 * 255).round()),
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
                maxLines: 4,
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
        );
      },
    );
  }
}
