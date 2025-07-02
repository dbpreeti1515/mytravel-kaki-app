import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_svgs.dart';

import '../../../../utils/network/network_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    startTimer();
    super.initState();
  }

  void startTimer() {
    Get.put(NetworkManager());
    Future.delayed(const Duration(seconds: 2), () {
      // final controller = Get.put(AuthRepository());
      // controller.screenRedirect(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Semantics(
          label: 'App Splash Screen Logo',
          hint:
              'The splash screen will disappear shortly and redirect to the appropriate screen',
          child: SizedBox(
            width: width * 0.3,
            height: height * 0.3,
            child: SvgPicture.asset(AppSvgs.appLogo),
          ),
        ),
      ),
    );
  }
}
