// import 'dart:convert'; // For decoding JSON
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart'; // For loading assets
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
// // Lottie package for animation

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   Map<String, dynamic> _jsonData = {}; // Store parsed JSON data

//   @override
//   void initState() {
//     super.initState();
//     _loadJsonData();
//   }

//   // Method to load JSON data from assets
//   Future<void> _loadJsonData() async {
//     // Load JSON from assets
//     final String response =
//         await rootBundle.loadString('assets/json/kaki_json.json');

//     // Decode the JSON string into a Map object
//     final Map<String, dynamic> data = json.decode(response);

//     // Set state to update the UI with the loaded data
//     setState(() {
//       _jsonData = data;
//     });

//     // Optionally, navigate to another screen after a delay (for example after 3 seconds)
//     await Future.delayed(Duration(seconds: 3));
//     context.pushNamed(RouteConstants.onBoarding); // Replace with your target screen
//   }

//   @override
//   Widget build(BuildContext context) {
//     final w = MediaQuery.of(context).size.width;
//     // final h = MediaQuery.of(context).size.height;
//     return Scaffold(
// backgroundColor: Color(0xffFFF7E6), // Splash screen background color
//       body: Center(
// child: Lottie.asset('assets/json/kaki_json.json',
//             width: w), // Lottie animation
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:my_travel_kaki_app/features/static/splash/controllers/splash_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final controller = Get.put(SplashScreenController());
    controller.startSplashTimer(context);
  }

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    //-----------this line for an appbar colour----------------
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.splashBg,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Center(
        child: ClipRect(
          child: Align(
            alignment: Alignment.center,
            heightFactor: 0.9,
            widthFactor: 1.0,
            child: Lottie.asset(
              "assets/json/kaki_json.json",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
