// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/app_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class ProfileBottomSheets {
  // pick image bottom sheet
  static void showImagePickerBottomSheet(BuildContext context,
      {required Function() cameraTap, required Function() galleryTap}) {
    var mq = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .04)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: mq.width * .025, horizontal: mq.width * .035),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: mq.width * .035),
                AppTextInter(
                  text: 'Update Profile Picture',
                  fontSize: AppSizer.fontSize18,
                  color: AppColors.fontBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .05),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildOption(context,
                        imageUrl: AppSvgs.camera,
                        label: 'Camera',
                        onTap: cameraTap),
                    buildOption(context,
                        imageUrl: AppSvgs.gallery,
                        label: 'Gallery',
                        onTap: galleryTap),
                  ],
                ),
                SizedBox(height: mq.width * .05),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget buildOption(BuildContext context,
      {required String imageUrl,
      required String label,
      required VoidCallback onTap}) {
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(mq.width * .04),
            decoration: BoxDecoration(
              color: AppColors.backContainer,
              borderRadius: BorderRadius.circular(mq.width * .035),
            ),
            child: SvgPicture.asset(
              imageUrl,
            ),
          ),
          SizedBox(height: mq.width * .025),
          AppTextInter(
            text: label,
            fontSize: AppSizer.fontSize16,
            color: AppColors.fontBlack,
            fontWeight: FontWeight.w500,
          )
        ],
      ),
    );
  }

// delete account bottom sheet
  static void showDeleteAccountBottomSheet(BuildContext context,
      {required Function() submitTap,
      required String title,
      required String message,
      required String alertNote}) {
    var mq = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .04)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: mq.width * .025, horizontal: mq.width * .035),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: mq.width * .035),
                AppTextInter(
                  text: title,
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.fontBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: message,
                  fontSize: AppSizer.fontSize16,
                  color: AppColors.shelterBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .02),
                AppTextInter(
                  text: alertNote,
                  fontSize: AppSizer.fontSize15,
                  color: AppColors.shelterGrey,
                  fontWeight: FontWeight.w500,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: mq.width * .05),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: AppButton(
                        text: 'Cancel',
                        onTap: () {
                          context.pop();
                        },
                        buttonColor: AppColors.white,
                        borderColor: AppColors.shelterGrey,
                        fontColor: AppColors.shelterGrey,
                        borderRadiuss: mq.width * .035,
                      ),
                    ),
                    SizedBox(width: mq.width * .02),
                    Expanded(
                        child: AppButton(
                      text: 'Submit',
                      onTap: submitTap,
                      buttonColor: AppColors.cancledColor,
                      fontColor: AppColors.white,
                      borderRadiuss: mq.width * .035,
                    )),
                  ],
                ),
                SizedBox(height: mq.width * .05),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showAutoCloseBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      builder: (context) {
        var mq = MediaQuery.of(context).size;
        // Start the timer after the sheet is built
        Future.delayed(Duration(seconds: 3), () {
          context.goNamed(RouteConstants.signInScreen);
        });

        return SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: 'Account Deleted !',
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.fontBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: 'Your profile has been successfully deleted. ',
                  fontSize: AppSizer.fontSize15,
                  color: AppColors.shelterGrey,
                  fontWeight: FontWeight.w500,
                  maxLines: 1,
                ),
                AppTextInter(
                  text: 'We’re sorry to see you go !',
                  fontSize: AppSizer.fontSize15,
                  color: AppColors.shelterBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .05),
              ],
            ),
          ),
        );
      },
    );
  }

// for hep and support screen
  static void helpAndSupportDialog(BuildContext context,
      {required Function() onTap}) {
    final mq = MediaQuery.of(context).size;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.white,
          insetPadding:
              EdgeInsets.symmetric(horizontal: 20), // controls outer padding
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(mq.width * .07),
          ),
          child: Container(
            width: mq.width * 0.9, // 👈 controls actual dialog width
            padding: EdgeInsets.symmetric(
                vertical: mq.width * .1, horizontal: mq.width * .07),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppSvgs.logoIcon,
                  width: mq.width * .4,
                ),
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: 'Thank You for Reaching Out!',
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.shelterBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .03),
                AppTextInter(
                  text:
                      'We’ve received your message and will get back to you soon. Your feedback is important to us!',
                  fontSize: AppSizer.fontSize14,
                  color: AppColors.grey,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                ),
                SizedBox(height: mq.width * .05),
                AppButton(
                  text: 'Return To Home',
                  onTap: onTap,
                  buttonColor: AppColors.primary,
                  borderRadiuss: mq.width * .035,
                  fontColor: AppColors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
