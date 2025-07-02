import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/constants/routers.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();
  // Varibales
  final PageController pageController = PageController();
  Rx<int> currentIndex = 0.obs;

  // Update Current Page When page Scroll
  void onPageUpdateIndicator(index) {
    currentIndex.value = index;
    SemanticsService.announce(
      'Page ${index + 1}',
      TextDirection.ltr,
    );
  }

  // Jump to specific dot selected Page
  void dotNavigationClick(index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);
    SemanticsService.announce(
      'Navigated to page ${index + 1}',
      TextDirection.ltr,
    );
  }

  // Update current index and jump to last Page
  void skipPage(BuildContext context) async {
    final prefs = UserPreferences();
    prefs.setIsFirstTime(false);
    currentIndex.value = 2;
    pageController.jumpToPage(2);
    context.pushReplacement(AppRouter.signIn);
  }
}
