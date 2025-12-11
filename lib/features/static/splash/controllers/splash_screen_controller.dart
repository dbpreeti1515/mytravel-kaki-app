// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';

import '../../../../data/datasources/local/user_prefrence.dart';

class SplashScreenController extends GetxController {
  void startSplashTimer(BuildContext context) {
    Timer(Duration(seconds: 3), () {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (context.mounted) {
          final prefs = UserPreferences();
          bool isFirstTime = await prefs.getIsFirstTime();

          log('---------------isFirstTime---$isFirstTime');

          // -- temporary code for testing
          // context.go(AppRoutes.bottomNavBar);

          if (isFirstTime) {
            await prefs.setIsFirstTimeFalse();
            context.goNamed(RouteConstants.onBoarding);
          } else {
            bool isLoggedIn = await prefs.getIsLoggedIn();
            if (isLoggedIn) {
              context.go(AppRoutes.bottomNavBar);
            } else {
              context.go(AppRoutes.signInScreen);
            }
          }
        }
      });
    });
  }
}
