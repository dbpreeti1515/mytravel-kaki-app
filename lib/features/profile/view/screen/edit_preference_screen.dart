// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../auth/controller/signup_controller.dart';
import '../../controller/edit_profile_controller.dart';

class EditPreferenceScreen extends StatelessWidget {
  EditPreferenceScreen({super.key});
  final controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final SignupController controller = Get.put(SignupController());

    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    final preferences = [
      {"title": "Nature", "icon": AppSvgs.nature},
      {"title": "Adventure", "icon": AppSvgs.adventure},
      {"title": "Culture", "icon": AppSvgs.culture},
      {"title": "Sightseeing", "icon": AppSvgs.sightseeing},
      {"title": "Luxury", "icon": AppSvgs.luxury},
      {"title": "Religious", "icon": AppSvgs.religious}
    ];

    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Travel Preferences',
          )),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.025),
          child: Column(
            children: [
              AppTextPoppins(
                text:
                    'Share your preferences, and we’ll tailor your trips to fit your style!',
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: height * 0.015),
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
              SizedBox(height: height * 0.015),
              SizedBox(height: height * 0.2),
              SaveButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class SaveButton extends StatelessWidget {
  const SaveButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      buttonColor: AppColors.primary,
      borderRadiuss: 8,
      fontColor: Colors.white,
      onTap: () {
        // Save logic here
      },
      text: 'Save',
    );
  }
}

// class CustomDropDown extends StatelessWidget {
//   const CustomDropDown({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // final double height = MediaQuery.of(context).size.height;
//     final double width = MediaQuery.of(context).size.width;
//     RxString selectedNationality = 'America'.obs;
//     final List<String> nationalities = [
//       'America',
//       'Malaysia',
//       'India',
//       'Japan',
//       'France'
//     ];

//     return Obx(() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('Nationality',
//               style: TextStyle(fontWeight: FontWeight.w500)),
//           const SizedBox(height: 6),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 width: width * 0.0035,
//                 color: AppColors.black.withOpacity(0.5),
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: DropdownButton<String>(
//               icon: Icon(
//                 Icons.keyboard_arrow_down_rounded,
//               ),
//               isExpanded: true,
//               value: selectedNationality.value,
//               underline: const SizedBox(),
//               items: nationalities
//                   .map((nation) => DropdownMenuItem(
//                         value: nation,
//                         child: Text(nation),
//                       ))
//                   .toList(),
//               onChanged: (value) {
//                 if (value != null) {
//                   selectedNationality.value = value;
//                 }
//               },
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }

// class CustomTextField extends StatelessWidget {
//   CustomTextField(
//       {super.key,
//       this.maxLines,
//       required this.label,
//       required this.controller,
//       this.keyboardType,
//       this.validator});
//   final String label;
//   final TextEditingController controller;
//   final TextInputType? keyboardType;
//   final String? Function(String?)? validator;

//   int? maxLines;

//   @override
//   Widget build(BuildContext context) {
//     // final double height = MediaQuery.of(context).size.height;
//     final double width = MediaQuery.of(context).size.width;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppTextPoppins(
//           text: label,
//           fontWeight: FontWeight.w400,
//           fontSize: width * 0.036,
//         ),
//         const SizedBox(height: 6),
//         AppTextField(
//           isBorder: true,
//           controller: controller,
//           maxLines: maxLines ?? 1,
//           keyboardType: keyboardType ?? TextInputType.text,
//           validator: validator ?? Validator.nullValidator,

//           // contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//           //border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       ],
//     );
//   }
// }
