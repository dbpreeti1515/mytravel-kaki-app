import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';

class SplashScreenController extends GetxController {
  void startSplashTimer(BuildContext context) {
    Timer(Duration(seconds: 3), () {
      context.goNamed(RouteConstants.onBoarding);
    });
  }
}
