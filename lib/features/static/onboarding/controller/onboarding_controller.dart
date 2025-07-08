import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/constants/routers.dart';

import '../../../../data/datasources/local/user_prefrence.dart';

class OnboardingScreenController extends GetxController {
  // Variables
  final PageController pageController = PageController();
  Rx<int> currentIndex = 0.obs;

  // Update current page when page is scrolled
  void onPageUpdateIndicator(int index) {
    currentIndex.value = index;
  }

  // Go to the next page when "Next" button is pressed or swipe left
  void nextPage(BuildContext context) {
    if (currentIndex.value == 2) {
      // If it's the last page, navigate to the login screen
      final prefs = UserPreferences();
      prefs.setIsFirstTime(false);
      context.go(AppRouter.signin_screen);
    } else {
      currentIndex.value = currentIndex.value + 1;
      pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.ease,
      );
    }
  }

  // Skip to the end if 'Skip' button is clicked
  void skipToEnd(BuildContext context) {
    final prefs = UserPreferences();
    prefs.setIsFirstTime(false);
    context.go(AppRouter.signin_screen);
  }

  // Go to the previous page when swipe right
  void previousPage() {
    if (currentIndex.value > 0) {
      currentIndex.value = currentIndex.value - 1;
      pageController.previousPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.ease,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
  }
}
