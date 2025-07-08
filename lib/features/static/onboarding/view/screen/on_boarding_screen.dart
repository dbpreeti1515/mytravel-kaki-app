// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import '../../../../../utils/components/buttons/custom_button.dart';
// import '../../../../../utils/components/text/app_text.dart';
// import '../../../../../utils/constants/app_colors.dart';
// import '../../../../../utils/constants/app_sizes.dart';
// import '../../controller/onboarding_controller.dart';
//
// class OnboardingScreenView extends StatelessWidget {
//   OnboardingScreenView({super.key});
//
//   final OnboardingScreenController controller =
//       Get.put(OnboardingScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         // Using Stack to layer widgets above each other
//         children: [
//           // Full-screen PageView for onboarding screens
//           Positioned.fill(
//             child: PageView(
//               controller: controller.pageController,
//               onPageChanged: controller.onPageUpdateIndicator,
//               children: [
//                 OnBoardingWidget(
//                   controller: controller,
//                   image: AppImages.onboarding1,
//                 ),
//                 OnBoardingWidget(
//                   controller: controller,
//                   image: AppImages.onboarding2,
//                 ),
//                 OnBoardingWidget(
//                   controller: controller,
//                   image: AppImages.onboarding3,
//                 ),
//               ],
//             ),
//           ),
//           // Content (text, buttons, etc.) on top of the images
//           Positioned(
//             bottom: 0,
//             child: Padding(
//               padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.08, vertical: height * 0.04),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Smooth Page Indicator
//
//                   SizedBox(height: height * 0.04),
//                   // Skip Button
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       SizedBox(
//                         width: width * 0.5,
//                         child: SmoothPageIndicator(
//                           controller: controller.pageController,
//                           count: 3,
//                           effect: ExpandingDotsEffect(
//                             dotHeight: 10, // Dot size
//                             dotWidth: 10,
//                             dotColor: AppColor.primaryColor3,
//                             activeDotColor: AppColor.primaryColor1,
//                           ),
//                         ),
//                       ),
//                       // Next Button
//                       GestureDetector(
//                         onTap: (){
//                           controller.nextPage(context);
//                         },
//                         child: Row(children: [
//                           AppTextPoppins(text: "Next"),
//                           SizedBox(
//                             width: width * 0.02,
//                           ),
//                           Icon(Icons.arrow_forward_ios_sharp,
//                             size: width*0.03,
//                           ),
//
//                         ]),
//                       )
//                     ],
//                   ),
//                   SizedBox(height: height * 0.02),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class OnBoardingWidget extends StatelessWidget {
//   final OnboardingScreenController controller;
//   final String image;
//
//   const OnBoardingWidget({
//     Key? key,
//     required this.controller,
//     required this.image,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     return Container(
//       height: height, // Full screen height
//       child: Center(
//         child: Image.asset(
//           image,
//           fit: BoxFit.fill, // Ensures the image covers the full screen
//           width: double.infinity, // Make sure the image takes the full width
//           height: double.infinity, // Make sure the image takes the full height
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/routers.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../utils/components/buttons/custom_button.dart';
import '../../../../../utils/components/text/app_text.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../../../utils/constants/app_sizes.dart';
import '../../controller/onboarding_controller.dart';

class OnboardingScreenView extends StatelessWidget {
  OnboardingScreenView({super.key});

  final OnboardingScreenController controller =
      Get.put(OnboardingScreenController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      // backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Full-screen PageView for onboarding screens
          Positioned.fill(
            child: PageView(
              controller: controller.pageController,
              onPageChanged: controller.onPageUpdateIndicator,
              children: [
                OnBoardingWidget(
                  controller: controller,
                  image: AppImages.onboarding1,
                ),
                OnBoardingWidget(
                  controller: controller,
                  image: AppImages.onboarding2,
                ),
                OnBoardingWidget(
                  controller: controller,
                  image: AppImages.onboarding3,
                ),
              ],
            ),
          ),

          Positioned(
              top: height * 0.07,
              right: width * 0.05,
              child: GestureDetector(
                  onTap: () {
                    context.push(AppRouter.signin_screen);
                  },
                  child: AppTextInter(
                    text: "Skip",
                    fontSize: AppSizer.fontSize13,
                  ))),
          // Content (text, buttons, etc.) on top of the images
          Obx(() {
            controller.currentIndex.value;
            return Positioned(
              bottom: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.08, vertical: height * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Smooth Page Indicator
                    SizedBox(height: height * 0.04),

                    // Skip Button & Next/Custom button logic

                    controller.currentIndex.value == 2
                        ? CustomeButton(
                            text: "Get Started",
                            onPressed: () {
                              // Navigate to the next screen (e.g., Home screen)
                              controller.skipToEnd(context);
                            },
                            buttonWidth: width * 0.85,
                            buttonHeight: height * 0.06,
                            colour: AppColors.primary,
                            textColour: Colors.white,
                            textSize: 18,
                          )
                        : Row(
                            children: [
                              SmoothPageIndicator(
                                controller: controller.pageController,
                                count: 3,
                                effect: ExpandingDotsEffect(
                                  dotHeight: 10, // Dot size
                                  dotWidth: 10,
                                  dotColor: AppColors.lightYellow,
                                  activeDotColor: AppColors.primary,
                                ),
                              ),
                              SizedBox(
                                width: width * 0.5,
                              ),
                              // Conditional Button (Next on other pages, Get Started on last)
                              GestureDetector(
                                onTap: () {
                                  controller.nextPage(context);
                                },
                                child: Row(
                                  children: [
                                    AppTextPoppins(text: "Next"),
                                    SizedBox(width: width * 0.02),
                                    Icon(
                                      Icons.arrow_forward_ios_sharp,
                                      size: width * 0.03,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                    SizedBox(height: height * 0.02),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class OnBoardingWidget extends StatelessWidget {
  final OnboardingScreenController controller;
  final String image;

  const OnBoardingWidget({
    Key? key,
    required this.controller,
    required this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      height: height, // Full screen height
      child: Center(
        child: Image.asset(
          image,
          fit: BoxFit.fill, // Ensures the image covers the full screen
          width: double.infinity, // Make sure the image takes the full width
          height: double.infinity, // Make sure the image takes the full height
        ),
      ),
    );
  }
}
