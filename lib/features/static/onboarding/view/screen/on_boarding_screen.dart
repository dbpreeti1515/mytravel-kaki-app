import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import '../../../../../utils/constants/app_images.dart';
import '../../../../../utils/constants/app_sizes.dart';
import '../../../../../utils/constants/app_strings.dart';
import '../../controller/onboarding_controller.dart';
import '../widgets/on_boarding_dot_navigation.dart';
import '../widgets/onboarding_view_widget.dart';

class OnboardingScreen extends StatelessWidget {
  static const String routeName = '/onBoarding';
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            right: -width * 0.05,
            top: -10,
            child: Image.asset(AppImages.onboardingBg),
          ),
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.onPageUpdateIndicator,
            children: const [
              OnboardingViewWidget(
                image: AppImages.onboarding1,
                title: AppStrings.onboardingTitle1,
                subtitle: AppStrings.onboardingSubtitle1,
              ),
              OnboardingViewWidget(
                image: AppImages.onboarding2,
                title: AppStrings.onboardingTitle2,
                subtitle: AppStrings.onboardingSubtitle2,
              ),
              OnboardingViewWidget(
                image: AppImages.onboarding3,
                title: AppStrings.onboardingTitle3,
                subtitle: AppStrings.onboardingSubtitle3,
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: height * 0.02),
              child: const OnBoradingDotNavigation(),
            ),
          ),
          Obx(
            () => Positioned(
              top: 50,
              right: 15,
              child: Semantics(
                label: controller.currentIndex.value != 2
                    ? "Skip to next page"
                    : "Proceed to next section",
                hint: "tap",
                child: InkWell(
                  onTap: () => controller.skipPage(context),
                  child: AppTextInter(
                    text: controller.currentIndex.value != 2 ? "Skip" : "Next",
                    color: Colors.black,
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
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
