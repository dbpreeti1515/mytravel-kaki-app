// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';

class EditPreferenceScreen extends StatelessWidget {
  EditPreferenceScreen({super.key});

  final EditProfileController prefController =
      Get.find<EditProfileController>();
  final PreferenceScreenController preferenceScreenController =
      Get.put(PreferenceScreenController());
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          prefController.resetToSavedPreferences();
        }
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Travel Preferences',
            onBack: () {
              prefController.resetToSavedPreferences();
              context.pop();
            },
          ),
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
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: width * 0.02,
                      mainAxisSpacing: width * 0.05,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: preferenceScreenController.preferences.length,
                    itemBuilder: (context, index) {
                      var preference =
                          preferenceScreenController.preferences[index];
                      return Obx(() {
                        final isSelected = prefController.selectedPreferenceIds
                            .contains(preference['id']);

                        return GestureDetector(
                          onTap: () {
                            prefController.togglePreference(preference['id']!);
                          },
                          child: Container(
                            alignment: Alignment.center,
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
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CacheImage(
                                  image: preference['icon']!,
                                  height: height * 0.06,
                                  fit: BoxFit.contain,
                                  errorWidget: SvgPicture.asset(
                                    AppSvgs.nature,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(height: height * 0.015),
                                AppTextInter(
                                    text:
                                        preference['title']!.capitalizeFirst ??
                                            '',
                                    color: Colors.black,
                                    fontSize: AppSizer.fontSize12,
                                    textAlign: TextAlign.center,
                                    fontWeight: FontWeight.w500,
                                    maxLines: 2),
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
                        backgroundColor: AppColors.cancledColor
                            .withAlpha((0.8 * 255).round()),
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
      ),
    );
  }
}
