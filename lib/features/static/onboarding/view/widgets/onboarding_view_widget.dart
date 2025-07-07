/*
// import 'package:flutter/material.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
// import '../../../../../utils/constants/app_colors.dart';
// import '../../../../../utils/constants/app_sizes.dart';
//
// class OnboardingViewWidget extends StatelessWidget {
//   final String image;
//   final String title;
//   final String subtitle;
//   const OnboardingViewWidget({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.subtitle,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//
//     return Scaffold(
//       backgroundColor: AppColors.transparent,
//       body: SizedBox(
//         height: height,
//         width: width,
//         child: Stack(
//           children: [
//             Positioned(
//               top: height * 0.2,
//               left: width * 0.1,
//               child: Image.asset(image),
//             ),
//             Positioned(
//               top: height * 0.75,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.05,
//                   vertical: height * 0.02,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AppTextPoppins(
//                       text: title,
//                       fontSize: AppSizer.fontSize28,
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     SizedBox(height: height * 0.01),
//                     SizedBox(
//                       width: width * 0.8,
//                       child: AppTextPoppins(
//                         text: subtitle,
//                         fontSize: AppSizer.fontSize15,
//                         color: Colors.black.withOpacity(0.6),
//                         maxLines: 3,
//                         height: 1.6,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/static/onboarding/controller/onboarding_controller.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../../utils/components/buttons/app_button.dart';
import '../../../../../utils/components/text/app_text.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../../../utils/constants/app_sizes.dart';


class OnboardingScreenView extends StatelessWidget {
  OnboardingScreenView({super.key});

  final List<String> headings = [
    'Trip\nManagement',
    'Smart Navigation &\nFleet Tracking',
    'Truck\nMaintenance',
  ];

  final List<String> descriptions = [
    'Get assigned jobs, update statuses, and track your progress effortlessly.',
    'View optimized routes, and manage vehicle details.',
    'Log services, track repairs, and keep your truck running smoothly with timely updates.',
  ];

  final OnboardingScreenController controller = Get.put(OnboardingScreenController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [//
          // Full-screen PageView for onboarding screens
          Expanded(
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                // Enable full-screen swipe
                if (details.primaryDelta! < 0) {
                  // Swiping left (next page)
                  controller.nextPage(context);
                } else if (details.primaryDelta! > 0) {
                  // Swiping right (previous page)
                  controller.previousPage();
                }
              },
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageUpdateIndicator,
                children: [
                  OnBoardingWidget(
                    controller: controller,
                    image: AppImages.onboarding1,
                    index: 0,
                  ),
                  OnBoardingWidget(
                    controller: controller,
                    image: AppImages.onboarding2,
                    index: 1,
                  ),
                  OnBoardingWidget(
                    controller: controller,
                    image: AppImages.onboarding3,
                    index: 2,
                  ),
                ],
              ),
            ),
          ),
          Obx(() {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.08, vertical: height * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: headings[controller.currentIndex.value],
                    fontSize: AppSizer.fontSize28, // Font size for heading
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontName: '',
                  ),
                  SizedBox(height: height * 0.02),
                  AppTextPoppins(
                    text: descriptions[controller.currentIndex.value],
                    fontSize: AppSizer.fontSize18, // Font size for description
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: height * 0.05),
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: 3,
                    effect: ExpandingDotsEffect(
                      dotHeight: 10, // Dot size
                      dotWidth: 10,
                      dotColor: AppColor.primaryColor3,
                      activeDotColor: AppColor.primaryColor1,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  CustomeButton(
                    text: "Next",
                    onPressed: () {
                      controller.nextPage(context);
                    },
                    buttonWidth: width * 0.85, // Custom button width
                    buttonHeight: height * 0.06, // Custom button height
                    colour: AppColor.primaryColor1,
                    textColour: Colors.white,
                    textSize: 18, // Custom text size
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}


class OnBoardingWidget extends StatelessWidget {
  final controller;

  final String image;
  final int index;

  OnBoardingWidget({
    Key? key,
    required this.controller,
    required this.image,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    BorderRadiusGeometry borderRadius = BorderRadius.zero;
    List<BoxShadow> boxShadows = [
      BoxShadow(
        color: AppColors.appScaffold.withOpacity(0.3),
        spreadRadius: 0,
        blurRadius: 50,
        offset: Offset(0, -5), // Top shadow
      ),
    ];

    if (index == 0) {
      borderRadius = BorderRadius.only(topLeft: Radius.circular(width * 0.19));
      boxShadows.add(BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        spreadRadius: 0,
        blurRadius: 20,
        offset: Offset(-5, 0), // Left shadow
      ));
    } else if (index == 2) {
      borderRadius = BorderRadius.only(topRight: Radius.circular(width * 0.19));
      boxShadows.add(BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        spreadRadius: 0,
        blurRadius: 20,
        offset: Offset(10, 0), // Right shadow
      ));
    }
    return Scaffold(
      body: Stack(
        children: [
          Align(
            alignment: Alignment.bottomLeft,
            child: Row(
              children: [
                if (index == 0) SizedBox(width: width * 0.06),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: borderRadius,
                      boxShadow: boxShadows,
                    ),
                    child: ClipRRect(
                      borderRadius: borderRadius,
                      child: SvgPicture.asset(
                        image,
                        height: height * 0.654,
                        width: width,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                ),
                if (index == 2) SizedBox(width: width * 0.06),
              ],
            ),
          ),
        ],
      ),
    );
  }
}





//
// class OnboardingScreenView extends StatelessWidget {
//   OnboardingScreenView({super.key});
//
//   final PageController pageController = PageController();
//   final List<String> headings = [
//     'Personalised Health Plans',
//     'Track Your Progress',
//     'Stay on Track with Reminders',
//   ];
//
//   final List<String> descriptions = [
//     'Get personalised plans for your meals, medicines, and workouts. Your health starts now!',
//     'Monitor your progress with easy-to-read graphs and stay motivated as you reach your health goals.',
//     'Stay on track with reminders for your medicines and workouts. We’ll keep you up-to-date.',
//   ];
//
//   OnboardingScreenController controller = OnboardingScreenController();
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Scaffold(
//       backgroundColor: AppColor.appBackgroundColor,
//       body: Stack(
//         alignment: Alignment.center,
//         children: [
//           PageView(
//             controller: controller.pageController,
//             onPageChanged: controller.onPageUpdateIndicator,
//             children: [
//               OnBoardingWidget(
//                 controller: controller,
//                 image: AppSvg.onboarding1,
//                 index: 0,
//               ),
//               OnBoardingWidget(
//                 controller: controller,
//                 image: AppSvg.onboarding2,
//                 index: 1,
//               ),
//               OnBoardingWidget(
//                 controller: controller,
//                 image: AppSvg.onboarding3,
//                 index: 2,
//               ),
//             ],
//           ),
//           Obx(() => buildOnboardingTextSection(
//                 headingText: headings[controller.currentIndex.value],
//                 descriptionText: descriptions[controller.currentIndex.value],
//                 screenHeight: height,
//                 screenWidth: width,
//               )),
//           Align(
//             alignment: Alignment.bottomRight,
//             child: InkWell(
//               onTap: () {
//                 controller.nextPage(context);
//               },
//               child: Container(
//                 margin: EdgeInsets.symmetric(
//                     vertical: width * 0.1, horizontal: width * 0.1),
//                 width: width * 0.11,
//                 height: width * 0.11,
//                 decoration: BoxDecoration(
//                     color: AppColor.primaryColor1,
//                     borderRadius: BorderRadius.circular(width * 0.028)),
//                 child: Icon(
//                   Icons.arrow_forward,
//                   color: Colors.white,
//                   size: width * 0.06,
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget buildOnboardingTextSection({
//     required String headingText,
//     required String descriptionText,
//     required double screenHeight,
//     required double screenWidth,
//   }) {
//     return Positioned(
//       top: screenHeight * 0.1,
//       left: screenWidth * 0.07,
//       child: SizedBox(
//         width: screenWidth * 0.9,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             MySofiaSansText(
//               text: headingText.toUpperCase(),
//               fontSize: screenWidth * 0.1,
//               height: screenHeight * 0.00135,
//               fontWeight: FontWeight.w800,
//             ),
//
//             SizedBox(height: screenHeight * 0.018),
//             MyManropeText(
//               text: descriptionText,
//               color: AppColor.primaryColor1,
//               height: screenHeight * 0.002,
//               fontWeight: FontWeight.w700,
//               fontSize: screenWidth * 0.035,
//               maxLines: 2,
//             ),
//             SizedBox(height: screenHeight * 0.018),
//             SmoothPageIndicator(
//               controller: controller.pageController,
//               count: 3,
//               onDotClicked: controller.dotNavigationClick,
//               effect: ExpandingDotsEffect(
//                 dotHeight: screenHeight * 0.01,
//                 dotWidth: screenWidth * 0.035,
//                 dotColor: AppColor.primaryColor3,
//                 activeDotColor: AppColor.primaryColor1,
//                 spacing: screenWidth * 0.02,
//               ),
//             )
//             // OnBoradingDotNavigation(),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class OnBoradingDotNavigation extends StatelessWidget {
//   OnBoradingDotNavigation({super.key});
//
//   OnboardingScreenController controller = Get.put(OnboardingScreenController());
//
//   @override
//   Widget build(BuildContext context) {
//     print("rrrrrr");
//
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return SmoothPageIndicator(
//       controller: controller.pageController,
//       count: 3,
//       onDotClicked: controller.dotNavigationClick,
//       effect: ExpandingDotsEffect(
//         dotHeight: height * 0.01,
//         dotWidth: width * 0.035,
//         dotColor: AppColor.primaryColor3,
//         activeDotColor: AppColor.primaryColor1,
//         spacing: width * 0.02,
//       ),
//     );
//   }
// }

*/
