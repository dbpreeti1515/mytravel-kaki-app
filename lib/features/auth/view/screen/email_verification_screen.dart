// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/utils/components/textfeild/app_textfeild.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
// import '../../../../utils/components/buttons/custom_button.dart';
// import '../../../../utils/components/textfeild/custom_textfield.dart';
// import '../../controller/signup_controller.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
//
// class EmailVerificationScreen extends StatelessWidget {
//   final SignupController controller = Get.put(SignupController());
//   final TextEditingController emailController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background Image (already provided)
//           Image.asset(AppImages.auth_bg, fit: BoxFit.cover, height: double.infinity, width: double.infinity),
//
//           // Sign Up text positioned outside the white container
//           Positioned(
//             top: height * 0.17, // Adjust position
//             left: width * 0.07, // Adjust position from left
//             child: AppTextPoppins(
//               text: 'Email Verification',
//               fontSize: AppSizer.fontSize24,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//
//           // White container at the bottom
//           Positioned(
//             bottom: 0, // Position at the bottom of the screen
//             left: 0,
//             right: 0,
//             child: Container(
//               height: height * 0.75,
//               padding: EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ), // Rounded top corners
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 10,
//                     offset: Offset(0, -1), // Adjusting shadow to be on top
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Text below the title
//                   SizedBox(height: 10),
//                   AppTextPoppins(
//                     text: 'Let’s Verify Your Email',
//                     fontSize: AppSizer.fontSize16, color: Colors.black
//                     , fontWeight: FontWeight.w600,
//                   ),
//                   AppTextPoppins(
//                     text: 'We sent your code to youremail@gmial.com, go ahead and enter it below.',
//                     fontSize: AppSizer.fontSize14, color: Colors.black45
//                     , fontWeight: FontWeight.w500,
//                   ),
//                   SizedBox(height: 30),
//                   // Email Field
//                   SizedBox(height: AppRes.height*0.04,),
//                   // Generate OTP Button
//                   CustomeButton(
//                     text: 'Verify OTP',
//                     colour: AppColors.primary,
//                     onPressed: () {
//                       controller.setEmail(emailController.text);
//                       // Call OTP generation logic
//                     },
//                   ),
//                   SizedBox(height: 20),
//                   // Sign in link
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       AppTextInter(text : 'I didn’t receive a code ', color: Colors.black, fontSize: AppSizer.fontSize14,),
//                       GestureDetector(
//                         onTap: () {
//                           // Navigate to Sign In screen
//                         },
//                         child:  AppTextInter(text : ' Resend ', color: AppColors.primary, fontSize: AppSizer.fontSize14,),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: height*0.03),
//                   Row(
//                     children: [
//                       // Left Divider
//                       Expanded(
//                         child: Divider(
//                           height: 1,
//                           color: Colors.grey.shade500,
//                         ),
//                       ),
//                       // Text with better padding
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 8.0),
//                         child: AppTextInter(
//                           text: "Or",
//                           fontSize: AppSizer.fontSize12,
//                           color: Colors.grey,
//                         ),
//                       ),
//                       // Right Divider
//                       Expanded(
//                         child: Divider(
//                           height: 1,
//                           color: Colors.grey.shade500,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   SizedBox(height: height*0.03),
//                   // Social Media Signup Options
//                   Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             // Google sign up
//                           },
//                           child: Container(
//                             width: width*0.8,
//                             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.black), // Black border
//                               borderRadius: BorderRadius.circular(12), // Circular border
//                             ),
//                             child: Center(
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min, // Ensures the button size fits the content
//                                 children: [
//                                   CircleAvatar(
//                                     backgroundColor: Colors.white,
//                                     radius: 18,
//                                     child: SvgPicture.asset(AppSvgs.ic_google,width: width*0.04),
//                                   ),
//                                   SizedBox(width: 5),
//                                   AppTextPoppins(
//                                     text: "Sign up with Google",
//                                     fontSize: 16,
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height*0.02),
//                         GestureDetector(
//                           onTap: () {
//                             // Google sign up
//                           },
//                           child: Container(
//                             width: width*0.8,
//                             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.black), // Black border
//                               borderRadius: BorderRadius.circular(12), // Circular border
//                             ),
//                             child: Center(
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min, // Ensures the button size fits the content
//                                 children: [
//                                   CircleAvatar(
//                                     backgroundColor: Colors.white,
//                                     radius: 18,
//                                     child: SvgPicture.asset(AppSvgs.ic_apple,width: width*0.04),
//                                   ),
//                                   SizedBox(width: 5),
//                                   AppTextPoppins(
//                                     text: "Sign up with Apple",
//                                     fontSize: 16,
//                                     color: Colors.black,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart'; // Import the Pinput package
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/constants/routers.dart';
import '../../controller/signup_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class EmailVerificationScreen extends StatelessWidget {
  final SignupController controller = Get.put(SignupController());
  final TextEditingController emailController = TextEditingController();

  EmailVerificationScreen({super.key});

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
                child:
                    SvgPicture.asset(AppSvgs.back_icon, color: Colors.white)),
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
                          'We sent your code to youremail@gmial.com, go ahead and enter it below.',
                      fontSize: AppSizer.fontSize12,
                      color: Colors.black45),
                  SizedBox(height: 30),
                  // OTP Field with Pinput
                  Center(
                    child: Pinput(
                      length: 4,
                      onCompleted: (pin) {
                        // Handle OTP verification logic here
                        controller.setEmail(pin);
                      },
                      defaultPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        textStyle: TextStyle(fontSize: 20, color: Colors.black),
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
                        textStyle: TextStyle(fontSize: 20, color: Colors.black),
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
                      context.push(AppRouter.basicInfoScreen);
                      controller.setEmail(emailController.text);
                      // Call OTP generation logic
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
        ],
      ),
    );
  }
}
