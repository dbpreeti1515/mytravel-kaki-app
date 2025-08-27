// // ignore_for_file: must_be_immutable
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/features/profile/controller/preference_screen_controller.dart';
// import '../../../../utils/components/appbar/app_appbar.dart';
// import '../../../../utils/components/buttons/app_button.dart';
// import '../../../../utils/components/text/app_text.dart';
// import '../../../../utils/constants/app_colors.dart';
// import '../../../../utils/constants/app_sizes.dart';

// class EditPreferenceScreen extends StatelessWidget {
//   EditPreferenceScreen({super.key});

//   final prefController = Get.put(PreferenceScreenController());

//   @override
//   Widget build(BuildContext context) {
//     final double height = MediaQuery.of(context).size.height;
//     final double width = MediaQuery.of(context).size.width;

//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size(width, height * 0.065),
//         child: const AppAppBar(title: 'Travel Preferences'),
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: width * 0.05,
//             vertical: height * 0.025,
//           ),
//           child: Column(
//             children: [
//               AppTextPoppins(
//                 text:
//                     'Share your preferences, and we’ll tailor your trips to fit your style!',
//                 fontSize: AppSizer.fontSize14,
//                 fontWeight: FontWeight.w400,
//                 color: AppColors.grey2,
//               ),
//               SizedBox(height: height * 0.015),
//               Expanded(
//                 child: GridView.builder(
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 3,
//                     crossAxisSpacing: width * .02,
//                     mainAxisSpacing: width * .05,
//                   ),
//                   itemCount: prefController.preferences.length,
//                   itemBuilder: (context, index) {
//                     var preference = prefController.preferences[index];
//                     return Obx(() {
//                       bool isSelected = prefController.selectedPreferenceIds
//                           .contains(preference['id']);
//                       return GestureDetector(
//                         onTap: () {
//                           prefController.togglePreference(preference['id']!);
//                         },
//                         child: Container(
//                           padding: EdgeInsets.all(width * 0.03),
//                           decoration: BoxDecoration(
//                             color: isSelected
//                                 ? AppColors.containerFill
//                                 : Colors.transparent,
//                             borderRadius: BorderRadius.circular(15),
//                             border: Border.all(
//                               color: isSelected
//                                   ? AppColors.primary
//                                   : AppColors.containerLightGreyBorder,
//                               width: 1,
//                             ),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               SvgPicture.asset(
//                                 preference['icon']!,
//                                 height: height * 0.06,
//                               ),
//                               SizedBox(height: height * 0.015),
//                               AppTextInter(
//                                 text:
//                                     preference['title']!.capitalizeFirst ?? '',
//                                 color: Colors.black,
//                                 fontSize: AppSizer.fontSize12,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     });
//                   },
//                 ),
//               ),
//               SizedBox(height: height * 0.015),
//               SizedBox(height: height * 0.2),
//               AppButton(
//                 onTap: () {
//                   if (prefController.selectedPreferenceIds.isEmpty) {
//                     // Show Flutter toast if no preference selected
//                     Fluttertoast.showToast(
//                       msg: "Please select at least one preference",
//                       backgroundColor:
//                           AppColors.cancledColor.withAlpha((0.8 * 255).round()),
//                       textColor: AppColors.white,
//                     );
//                   } else {
//                     prefController.updatePreferences(context);
//                   }
//                 },
//                 text: 'Submit',
//                 buttonColor: AppColors.ornageColor,
//                 borderRadiuss: width * .02,
//                 fontColor: AppColors.white,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// //

// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';

class EditPreferenceScreen extends StatelessWidget {
  EditPreferenceScreen({super.key});

  final EditProfileController prefController =
      Get.find<EditProfileController>();

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(width, height * 0.065),
        child: const AppAppBar(title: 'Travel Preferences'),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.025,
          ),
          child: Column(
            children: [
              AppTextPoppins(
                text:
                    'Share your preferences, and we’ll tailor your trips to fit your style!',
                fontSize: AppSizer.fontSize14,
                fontWeight: FontWeight.w400,
                color: AppColors.grey2,
              ),
              SizedBox(height: height * 0.015),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: width * .02,
                    mainAxisSpacing: width * .05,
                  ),
                  itemCount: prefController.preferences.length,
                  itemBuilder: (context, index) {
                    var preference = prefController.preferences[index];
                    return Obx(() {
                      final isSelected = prefController.selectedPreferenceIds
                          .contains(preference['id']);

                      return GestureDetector(
                        onTap: () {
                          prefController.togglePreference(preference['id']!);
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
                              ),
                              SizedBox(height: height * 0.015),
                              AppTextInter(
                                text:
                                    preference['title']!.capitalizeFirst ?? '',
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
              SizedBox(height: height * 0.015),
              AppButton(
                onTap: () {
                  if (prefController.selectedPreferenceIds.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "Please select at least one preference",
                      backgroundColor:
                          AppColors.cancledColor.withAlpha((0.8 * 255).round()),
                      textColor: AppColors.white,
                    );
                  } else {
                    prefController.updatePreferences(context);
                  }
                },
                text: 'Submit',
                buttonColor: AppColors.ornageColor,
                borderRadiuss: width * .02,
                fontColor: AppColors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
