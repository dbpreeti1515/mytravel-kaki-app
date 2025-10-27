import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import '../../../../utils/constants/app_sizes.dart';

class PreferenceScreen extends StatefulWidget {
  const PreferenceScreen({super.key});

  @override
  State<PreferenceScreen> createState() => _PreferenceScreenState();
}

class _PreferenceScreenState extends State<PreferenceScreen> {
  late CreateProfileController controller;
  final PreferenceScreenController preferenceScreenController =
      Get.put(PreferenceScreenController());

  @override
  void initState() {
    super.initState();
    controller = Get.put(CreateProfileController());
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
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
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                AppSvgs.back_icon,
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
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
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  AppTextPoppins(
                    text: 'Let’s Personalize Your Travel Experience!',
                    fontSize: AppSizer.fontSize16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                  AppTextPoppins(
                    text:
                        'Share your preferences, and we’ll tailor your experiences to fit your style!',
                    fontSize: AppSizer.fontSize12,
                    color: Colors.black45,
                  ),
                  // Preferences List
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: width * 0.02,
                        mainAxisSpacing: width * 0.05,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: preferenceScreenController.preferences.length,
                      itemBuilder: (context, index) {
                        final preference =
                            preferenceScreenController.preferences[index];

                        // Wrap only the container that depends on isSelected
                        return Obx(() {
                          final isSelected = preferenceScreenController
                              .isSelected(preference['title']!);

                          return GestureDetector(
                            onTap: () {
                              preferenceScreenController
                                  .togglePreference(preference['title']!);
                            },
                            child: Container(
                              alignment: Alignment.center,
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
                      if (preferenceScreenController
                          .selectedPreferences.isEmpty) {
                        Fluttertoast.showToast(
                          msg: "Please select at least one preference",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );
                      } else {
                        controller.createUserProfile(context);
                      }
                    },
                  ),
                  SizedBox(
                    height: height * .1,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
