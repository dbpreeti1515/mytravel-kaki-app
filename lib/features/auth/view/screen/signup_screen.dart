import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/textfeild/custom_textfield.dart';
import '../../controller/signup_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class SignUpScreen extends StatelessWidget {
  final SignupController controller = Get.put(SignupController());
  final formKey = GlobalKey<FormState>();

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (already provided)
          Image.asset(AppImages.auth_bg,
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
                child: SvgPicture.asset(AppSvgs.back_icon,
                    colorFilter:
                        ColorFilter.mode(Colors.white, BlendMode.srcIn))),
          ),
          // Sign Up text positioned outside the white container
          Positioned(
            top: height * 0.17, // Adjust position
            left: width * 0.07, // Adjust position from left
            child: AppTextPoppins(
              text: 'Sign Up',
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
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text below the title
                    SizedBox(height: 10),
                    AppTextPoppins(
                      text: 'Ready to explore the world?',
                      fontSize: AppSizer.fontSize16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    AppTextPoppins(
                      text:
                          'Sign up to plan and book your next trip with ease!',
                      fontSize: AppSizer.fontSize14,
                      color: Colors.black45,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: 30),
                    // Email Field
                    CustomTextField(
                      label: 'Email',
                      controller: controller.emailController,
                      validator: Validator.validateEmail,
                      hintText: 'Enter Your Email',
                    ),
                    SizedBox(
                      height: AppRes.height * 0.04,
                    ),
                    // Generate OTP Button
                    CustomeButton(
                        text: 'Generate OTP',
                        colour: AppColors.primary,
                        onPressed: () {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }
                          controller.signUpUser(context);
                          // context.pushNamed(
                          //     RouteConstants.emailVerificationScreen,
                          //     );
                        }),
                    SizedBox(height: 20),
                    // Sign in link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppTextInter(
                          text: 'Already a member? ',
                          color: Colors.black,
                          fontSize: AppSizer.fontSize14,
                        ),
                        GestureDetector(
                          onTap: () {
                            context.pushNamed(RouteConstants.signInScreen);
                          },
                          child: AppTextInter(
                            text: ' Sign in ',
                            color: AppColors.primary,
                            fontSize: AppSizer.fontSize14,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.03),
                    Row(
                      children: [
                        // Left Divider
                        Expanded(
                          child: Divider(
                            height: 1,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        // Text with better padding
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: AppTextInter(
                            text: "Or",
                            fontSize: AppSizer.fontSize12,
                            color: Colors.grey,
                          ),
                        ),
                        // Right Divider
                        Expanded(
                          child: Divider(
                            height: 1,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.03),
                    // Social Media Signup Options
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Google sign up
                            },
                            child: Container(
                              width: width * 0.8,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 5),
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.black), // Black border
                                borderRadius: BorderRadius.circular(
                                    12), // Circular border
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize
                                      .min, // Ensures the button size fits the content
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: 18,
                                      child: SvgPicture.asset(AppSvgs.ic_google,
                                          width: width * 0.04),
                                    ),
                                    SizedBox(width: 5),
                                    AppTextPoppins(
                                      text: "Sign up with Google",
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.02),
                          GestureDetector(
                            onTap: () {
                              // Google sign up
                            },
                            child: Container(
                              width: width * 0.8,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 5),
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.black), // Black border
                                borderRadius: BorderRadius.circular(
                                    12), // Circular border
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize
                                      .min, // Ensures the button size fits the content
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: 18,
                                      child: SvgPicture.asset(AppSvgs.ic_apple,
                                          width: width * 0.04),
                                    ),
                                    SizedBox(width: 5),
                                    AppTextPoppins(
                                      text: "Sign up with Apple",
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
