import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/email_verification_screen_controller.dart';
import 'package:my_travel_kaki_app/features/auth/controller/signin_screen_controller.dart';
import 'package:pinput/pinput.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class EmailVerificationScreen extends StatelessWidget {
  final String email;
  const EmailVerificationScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final EmailVerificationScreenController controller =
        Get.put(EmailVerificationScreenController());
    final SignInScreenController signUpScreenController =
        Get.put(SignInScreenController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Background Image (already provided)
          Image.asset(AppImages.authBg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),
          Positioned(
            top: height * 0.08, // Adjust position
            left: width * 0.07,
            child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: SvgPicture.asset(AppSvgs.backIcon,
                    colorFilter:
                        ColorFilter.mode(AppColors.white, BlendMode.srcIn))),
          ),
          // Sign Up text positioned outside the white container
          Positioned(
            top: height * 0.17, // Adjust position
            left: width * 0.07, // Adjust position from left
            child: AppTextPoppins(
              text: 'Email Verification',
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),

          // White container at the bottom
          Positioned(
            bottom: 0, // Position at the bottom of the screen
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ), // Rounded top corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -1), // Adjusting shadow to be on top
                  ),
                ],
              ),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text below the title
                    SizedBox(height: 10),
                    AppTextPoppins(
                      text: 'Let’s Verify Your Email',
                      fontSize: AppSizer.fontSize16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    AppTextPoppins(
                      text:
                          'We sent your code to $email go ahead and enter it below.',
                      fontSize: AppSizer.fontSize12,
                      color: Colors.black45,
                      fontWeight: FontWeight.w500,
                      maxLines: 4,
                    ),
                    SizedBox(height: 30),
                    // OTP Field with Pinput
                    Center(
                      child: Pinput(
                        controller: controller.otpController,
                        length: 4,
                        defaultPinTheme: PinTheme(
                          width: 50,
                          height: 50,
                          textStyle:
                              TextStyle(fontSize: 20, color: Colors.black),
                          decoration: BoxDecoration(
                            color: Colors.grey
                                .shade200, // Light grey background color for each field
                            // border: Border.all(color: Colors.grey.shade500), // Border color
                            borderRadius:
                                BorderRadius.circular(8), // Rounded corners
                          ),
                        ),
                        // Adjust spacing between input fields
                        submittedPinTheme: PinTheme(
                          width: 50,
                          height: 50,
                          textStyle:
                              TextStyle(fontSize: 20, color: Colors.black),
                          decoration: BoxDecoration(
                            color: Colors.grey
                                .shade200, // Light grey background color for each field
                            // border: Border.all(color: Colors.grey.shade500), // Border color
                            borderRadius:
                                BorderRadius.circular(8), // Rounded corners
                          ),
                        ),
                        // separator: SizedBox(width: 12), // Space between each field
                      ),
                    ),

                    SizedBox(height: AppRes.height * 0.04),
                    // Verify OTP Button
                    CustomeButton(
                      text: 'Verify OTP',
                      colour: AppColors.primary,
                      onPressed: () {
                        // if (controller.formKey.currentState!.validate()) {
                        //   return;
                        // }
                        // Call OTP generation logic
                        controller.verifyOtp(context, email);
                        // context.pushNamed(RouteConstants.basicInfoScreen);
                      },
                    ),
                    SizedBox(height: 20),
                    // Sign in link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppTextInter(
                          text: 'I didn’t receive a code ',
                          color: Colors.black,
                          fontSize: AppSizer.fontSize14,
                        ),
                        GestureDetector(
                          onTap: () {
                            // Resend OTP logic here
                            signUpScreenController.signInUser(context,
                                shouldNavigate: false, email: email);
                          },
                          child: AppTextInter(
                            text: ' Resend ',
                            color: AppColors.primary,
                            fontSize: AppSizer.fontSize14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
