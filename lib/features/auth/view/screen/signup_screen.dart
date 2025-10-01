import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/signin_screen_controller.dart';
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
    final SignInScreenController socialController =
        Get.put(SignInScreenController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Image.asset(AppImages.auth_bg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),
          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: AppTextPoppins(
              text: 'Sign Up',
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: EdgeInsets.all(width * .05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(width * .04)),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, -1)),
                ],
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: width * .02),
                      AppTextPoppins(
                        text: 'Your Malaysia Experience Starts Here',
                        fontSize: AppSizer.fontSize16,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      AppTextPoppins(
                        text:
                            'Join us to explore, experience and make lasting memories!',
                        fontSize: AppSizer.fontSize12,
                        color: Colors.black45,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: width * .035),
                      CustomTextField(
                        label: 'Email',
                        controller: controller.emailController,
                        validator: Validator.validateEmail,
                        hintText: 'Enter Your Email',
                      ),
                      SizedBox(height: AppRes.height * 0.04),
                      CustomeButton(
                          text: 'Generate OTP',
                          colour: AppColors.primary,
                          onPressed: () {
                            if (!formKey.currentState!.validate()) {
                              return;
                            }
                            controller.signUpUser(context);
                          }),
                      SizedBox(height: width * .046),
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
                              text: ' Sign In ',
                              color: AppColors.primary,
                              fontSize: AppSizer.fontSize14,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.03),
                      Row(
                        children: [
                          Expanded(
                              child: Divider(
                                  height: 1, color: Colors.grey.shade500)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: AppTextInter(
                              text: "Or",
                              fontSize: AppSizer.fontSize12,
                              color: Colors.grey,
                            ),
                          ),
                          Expanded(
                              child: Divider(
                                  height: 1, color: Colors.grey.shade500)),
                        ],
                      ),
                      SizedBox(height: height * 0.03),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildSocialButton(() {
                              socialController.userSignInWithGoogle(context);
                            }, AppSvgs.ic_google, "Sign up with Google", width),
                            SizedBox(height: height * 0.02),
                            _buildSocialButton(() {}, AppSvgs.ic_apple,
                                "Sign up with Apple", width),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildSocialButton(
    Function()? onTap, String icon, String text, double width) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      alignment: Alignment.center,
      width: width * 0.85,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 18,
            child: SvgPicture.asset(icon, width: width * 0.04),
          ),
          SizedBox(width: width * .01),
          AppTextPoppins(
            text: text,
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    ),
  );
}
