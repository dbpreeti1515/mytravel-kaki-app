// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/models/verify_otp_model.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

import '../../../../utils/components/routes/routes_const.dart';

class AuthBottomSheets {
  static void showOtpVerificationBottomSheet(
      BuildContext context, OtpVerifyData userData) {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      builder: (context) {
        var mq = MediaQuery.of(context).size;
        Future.delayed(Duration(seconds: 3), () {
          // Navigate
          if (userData.isFormComplete == true) {
            context.goNamed(RouteConstants.bottomNavBar);
          } else {
            context.pushNamed(RouteConstants.basicInfoScreen);
          }
        });

        return SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: mq.width * .05),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(
                        Icons.cancel_outlined,
                        size: mq.width * .1,
                      ),
                    ),
                  ),
                ),
                SvgPicture.asset(AppSvgs.verifiedOtp),
                SizedBox(height: mq.width * .05),
                AppTextInter(
                  text: 'OTP Verified Successfully',
                  fontSize: AppSizer.fontSize20,
                  color: AppColors.fontBlack,
                  fontWeight: FontWeight.w500,
                ),
                AppTextInter(
                  text: "Welcome aboard! Let's start exploring.",
                  fontSize: AppSizer.fontSize16,
                  color: AppColors.greenColor,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: mq.width * .1),
              ],
            ),
          ),
        );
      },
    );
  }
}
