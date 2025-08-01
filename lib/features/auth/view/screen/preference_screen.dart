// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:my_travel_kaki_app/utils/components/textfeild/app_textfeild.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
// import '../../../../utils/components/buttons/custom_button.dart';
// import '../../../../utils/components/textfeild/custom_textfield.dart';
// import '../../../../utils/constants/routers.dart';
// import '../../controller/signup_controller.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
//
// class PreferenceScreen extends StatelessWidget {
//   final SignupController controller = Get.put(SignupController());
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       body: Stack(
//         children: [
//
//           Image.asset(AppImages.auth_bg, fit: BoxFit.cover, height: double.infinity, width: double.infinity),
//           Positioned(
//             top: height * 0.08, // Adjust position
//             left: width * 0.07,
//             child : GestureDetector(
//                 onTap: (){
//                   context.pop();
//                 },child: SvgPicture.asset(AppSvgs.back_icon, color: Colors.white)),
//           ),
//
//           Positioned(
//             top: height * 0.17, // Adjust position
//             left: width * 0.07, // Adjust position from left
//             child: AppTextPoppins(
//               text: 'Travel Preferences',
//               fontSize: AppSizer.fontSize24,
//               fontWeight: FontWeight.w600,
//               color: Colors.white,
//             ),
//           ),
//
//
//           Positioned(
//             bottom: 0, // Position at the bottom of the screen
//             left: 0,
//             right: 0,
//             child: Container(
//               height: height * 0.75,
//               padding: EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ), // Rounded top corners
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 10,
//                     offset: Offset(0, -1), // Adjusting shadow to be on top
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   SizedBox(height: 10),
//                   AppTextPoppins(
//                     text: 'Let’s Personalize Your Travel Experience!',
//                     fontSize: AppSizer.fontSize16, color: Colors.black
//                     , fontWeight: FontWeight.w600,
//                   ),
//                   AppTextPoppins(
//                     text: 'Share your preferences, and we’ll tailor your trips to fit your style!',
//                     fontSize: AppSizer.fontSize14, color: Colors.black45
//                     , fontWeight: FontWeight.w500,
//                   ),
//                   SizedBox(height: 30),
//
//
//                   CustomeButton(
//                     text: 'Continue',
//                     colour: AppColors.primary,
//                     onPressed: () {
//                       context.pushNamed(AppRouter.bottomNavBar);
//
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';

// Ensure the correct controller is imported

class PreferenceScreen extends StatelessWidget {
  // Initialize the correct controller
  final CreateProfileController controller = Get.put(CreateProfileController());

  PreferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    List<Map<String, String>> preferences = [
      {
        "title": "Nature",
        "id": "6870e30d21132b4d152a9f31",
        "icon": AppSvgs.nature
      },
      {
        "title": "Adventure",
        "id": "6870e48521132b4d152a9f32",
        "icon": AppSvgs.adventure
      },
      {
        "title": "Culture",
        "id": "6870e30d21132b4d152a9f33",
        "icon": AppSvgs.culture
      },
      {
        "title": "Sightseeing",
        "id": "6870e30d21132b4d152a9f34",
        "icon": AppSvgs.sightseeing
      },
      {
        "title": "Luxury",
        "id": "6870e30d21132b4d152a9f35",
        "icon": AppSvgs.luxury
      },
      {
        "title": "Religious",
        "id": "6870e30d21132b4d152a9f36",
        "icon": AppSvgs.religious
      }
    ];

    // final preferences = [
    //   {"title": "Nature", "icon": AppSvgs.nature},
    //   {"title": "Adventure", "icon": AppSvgs.adventure},
    //   {"title": "Culture", "icon": AppSvgs.culture},
    //   {"title": "Sightseeing", "icon": AppSvgs.sightseeing},
    //   {"title": "Luxury", "icon": AppSvgs.luxury},
    //   {"title": "Religious", "icon": AppSvgs.religious}
    // ];

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(AppImages.auth_bg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),
          Positioned(
            top: height * 0.08,
            left: width * 0.07,
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context); // Go back when back icon is tapped
                },
                child: SvgPicture.asset(AppSvgs.back_icon,
                    colorFilter:
                        ColorFilter.mode(AppColors.white, BlendMode.srcIn))),
          ),
          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: AppTextPoppins(
              text: 'Travel Preferences',
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  AppTextPoppins(
                    text: 'Let’s Personalize Your Travel Experience!',
                    fontSize: AppSizer.fontSize16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  AppTextPoppins(
                      text:
                          'Share your preferences, and we’ll tailor your trips to fit your style!',
                      fontSize: AppSizer.fontSize12,
                      color: Colors.black45),
                  SizedBox(height: 30),

                  // Preferences List
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: width * .02,
                        mainAxisSpacing: width * .05,
                      ),
                      itemCount: preferences.length,
                      itemBuilder: (context, index) {
                        var preference = preferences[index];
                        return Obx(() {
                          bool isSelected = controller.selectedPreferences
                              .contains(preference['title']);
                          return GestureDetector(
                            onTap: () {
                              controller.togglePreference(preference['title']!);
                            },
                            child: Container(
                              padding: EdgeInsets.all(width * 0.03),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.containerFill
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.containerLightGreyBorder,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    preference['icon']!,
                                    height: height * 0.06,
                                    // color: isSelected ? Colors.white : Colors.black,
                                  ),
                                  SizedBox(height: height * 0.015),
                                  AppTextInter(
                                    text: preference['title']!,
                                    color: Colors.black,
                                    fontSize: AppSizer.fontSize12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                      },
                    ),
                  ),

                  // Continue Button
                  CustomeButton(
                    text: 'Continue',
                    colour: AppColors.primary,
                    onPressed: () {
                      print(controller.nameController.text);
                      print(controller.addressController.text);
                      print(controller.ageController.text);
                      print(controller.genderController.valueSelected.value);
                      print(controller
                          .nationalityDropdownController.valueSelected.value);
                      print(controller.passportController.text);
                      print(controller.selectedPreferences);
                      controller.createUserProfile(context);
                      // context.pushNamed(RouteConstants.bottomNavBar);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
