// import 'package:flutter/material.dart';
// import '../../../../../utils/constants/app_colors.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import '../../controller/onboarding_controller.dart';
//
// class OnBoradingDotNavigation extends StatelessWidget {
//   const OnBoradingDotNavigation({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     final controller = OnboardingScreenController.instance;
//     return SmoothPageIndicator(
//       controller: controller.pageController,
//       count: 3,
//       onDotClicked: controller.dotNavigationClick,
//       effect: ExpandingDotsEffect(
//         dotHeight: height * 0.01,
//         dotWidth: width * 0.035,
//         dotColor: AppColors.lightYellow,
//         activeDotColor: AppColors.darkYellow,
//         spacing: width * 0.02,
//       ),
//     );
//   }
// }
