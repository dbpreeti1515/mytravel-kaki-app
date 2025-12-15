import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/app_button.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';

class BookingScreenBottomsheet {
  static void showCancelOrderBottom(
    BuildContext context, {
    required TextEditingController controller,
    required Function() proceedTap,
    required GlobalKey<FormState> formKey,
  }) {
    var mq = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .07)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    vertical: mq.width * .025, horizontal: mq.width * .035),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: mq.width * .035),
                    Row(
                      children: [
                        AppTextInter(
                          text: 'Booking Cancellation !',
                          fontSize: AppSizer.fontSize20,
                          color: AppColors.fontBlack,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(
                          width: mq.width * .05,
                        ),
                        InkWell(
                            onTap: () => showCancellationPolicy(context),
                            child: Icon(Icons.error_outline))
                      ],
                    ),
                    SizedBox(
                      height: mq.height * .025,
                    ),
                    Form(
                      key: formKey,
                      child: CustomTextField(
                        validator: Validator.nullValidator,
                        label: 'Reason For Cancellation',
                        controller: controller,
                        maxLines: 3,
                        hintText:
                            'Please let us know the reason for canceling...',
                      ),
                    ),
                    SizedBox(height: mq.width * .05),
                    AppTextInter(
                      text:
                          'Your refund will be processed based on the cancellation policy. Refunds may take 5-7 business days to appear.',
                      fontSize: AppSizer.fontSize12,
                      color: AppColors.grey,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: mq.height * .025,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: AppButton(
                            text: 'Close',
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
                            text: 'Proceed',
                            onTap: () {
                              if (formKey.currentState?.validate() ?? false) {
                                proceedTap();
                              }
                            },
                            buttonColor: AppColors.cancledColor,
                            fontColor: AppColors.white,
                            borderRadiuss: mq.width * .035,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

// auto close bottomSheet
  // static void showAutoCloseBottomSheet(BuildContext context) {
  //   var mq = MediaQuery.of(context).size;
  //   showModalBottomSheet(
  //     context: context,
  //     isDismissible: false,
  //     enableDrag: false,
  //     shape: RoundedRectangleBorder(
  //       borderRadius:
  //           BorderRadius.vertical(top: Radius.circular(mq.width * .07)),
  //     ),
  //     builder: (context) {
  //       // Start the timer after the sheet is built
  //       Future.delayed(Duration(seconds: 3), () {
  //         context.pop();
  //       });

  //       return SafeArea(
  //         child: SizedBox(
  //           width: double.infinity,
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               SizedBox(height: mq.width * .05),
  //               AppTextInter(
  //                 text: 'Booking Cancelled Successfully!',
  //                 fontSize: AppSizer.fontSize20,
  //                 color: AppColors.fontBlack,
  //                 fontWeight: FontWeight.w500,
  //               ),
  //               SizedBox(height: mq.width * .05),
  //               AppTextInter(
  //                 text: ' Your booking has been successfully cancelled.',
  //                 fontSize: AppSizer.fontSize15,
  //                 color: AppColors.shelterGrey,
  //                 fontWeight: FontWeight.w500,
  //                 maxLines: 1,
  //               ),
  //               AppTextInter(
  //                 text: 'A confirmation email has been sent to you.',
  //                 fontSize: AppSizer.fontSize15,
  //                 color: AppColors.shelterBlack,
  //                 fontWeight: FontWeight.w500,
  //               ),
  //               SizedBox(height: mq.width * .1),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  static void showCancellationPolicy(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .07)),
      ),
      builder: (context) {
        return SafeArea(
          child: Container(
            padding: EdgeInsets.all(mq.width * .025),
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: 'Cancellation Policy',
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.fontBlack,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .035),
                AppTextInter(
                  text:
                      'You can cancel your booking through the app. The refund will be processed according to the following policy:\n7+ days before: Full refund\n3-6 days before: 50% refund\nLess than 2 days before: No refund\nThe agent will notify you of the refund decision.',
                  fontSize: AppSizer.fontSize12,
                  color: AppColors.shelterGrey,
                  fontWeight: FontWeight.w400,
                  maxLines: 6,
                ),
                SizedBox(height: mq.width * .05),
              ],
            ),
          ),
        );
      },
    );
  }

// review and rating
  static void submitReviewAndRating(BuildContext context,
      {required Function() onTap}) {
    var mq = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(mq.width * .07)),
      ),
      builder: (_) {
        return SafeArea(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
                vertical: mq.width * .1, horizontal: mq.width * .1),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppSvgs.logoIcon,
                    width: mq.width * .4,
                  ),
                  SizedBox(
                    height: mq.width * .05,
                  ),
                  AppTextInter(
                    text: 'Thank You For The Review !',
                    fontSize: AppSizer.fontSize20,
                    color: AppColors.shelterBlack,
                    fontWeight: FontWeight.w500,
                  ),
                  AppTextInter(
                    text:
                        'Your review helps us continue to provide excellent service to all our customers. ',
                    fontSize: AppSizer.fontSize14,
                    color: AppColors.grey,
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: mq.width * .05,
                  ),
                  AppButton(
                    text: 'OK',
                    onTap: onTap,
                    buttonColor: AppColors.primary,
                    borderRadiuss: mq.width * .035,
                    fontColor: AppColors.white,
                  )
                ]),
          ),
        );
      },
    );
  }
}
