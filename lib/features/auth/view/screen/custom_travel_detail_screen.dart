import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class CustomTravelDetailScreen extends StatelessWidget {
  final CreateProfileController controller = Get.put(CreateProfileController());
  final formKey = GlobalKey<FormState>();

  CustomTravelDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      // resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Image.asset(AppImages.auth_bg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),
          Positioned(
            top: height * 0.08, // Adjust position
            left: width * 0.07,
            child: GestureDetector(
                onTap: () {
                  context.pop();
                },
                child: SvgPicture.asset(AppSvgs.back_icon,
                    colorFilter:
                        ColorFilter.mode(AppColors.white, BlendMode.srcIn))),
          ),
          // Sign Up text positioned outside the white container
          Positioned(
            top: height * 0.17, // Adjust position
            left: width * 0.07, // Adjust position from left
            child: AppTextPoppins(
              text: 'Create Your Account',
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),

          // White container at the bottom
          Positioned(
            bottom: 0, // Position at the bottom of the screen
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
                ), // Rounded top corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -1), // Adjusting shadow to be on top
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text below the title
                      SizedBox(height: 10),
                      AppTextPoppins(
                        text: 'Customize Your Travel Details',
                        fontSize: AppSizer.fontSize16,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      AppTextPoppins(
                        text:
                            'Enter your nationality, passport information, and other essential details to get started.',
                        fontSize: AppSizer.fontSize14,
                        color: Colors.black45,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 30),
                      CustomExpandedDropdown(
                        validator: Validator.nullValidator,
                        title: 'Nationality',
                        controller: controller.nationalityDropdownController,
                        buttonWidth: width * .9,
                        hintText: 'Select Country',
                        buttonHeight: width * .12,
                        listOfItems: controller.nationality,
                        onChanged: (value) {
                          controller.passportController.clear();
                          controller.icPassController.clear();
                          controller.selectedNationality.value = value;
                        },
                      ),
                      SizedBox(
                        height: AppRes.height * 0.031,
                      ),
                      // Email Field
                      Obx(() {
                        final isMalaysia =
                            controller.selectedNationality.value == 'Malesia';
                        return CustomTextField(
                          validator: isMalaysia
                              ? Validator.validateICNumber
                              : Validator.validatePassportNumber,
                          hintText: isMalaysia
                              ? 'Enter your IC number'
                              : 'Enter your passport number',
                          label: isMalaysia ? 'IC Number' : 'Passport Number',
                          controller: isMalaysia
                              ? controller.icPassController
                              : controller.passportController,
                        );
                      }),
                      SizedBox(
                        height: AppRes.height * 0.04,
                      ), // Email Field
                      CustomTextField(
                        validator: Validator.nullValidator,
                        hintText: 'Enter your full address',
                        label: 'Address',
                        controller: controller.addressController,
                        maxLines: 2,
                      ),
                      SizedBox(
                        height: width * .1,
                      ), // Email Field

                      // Generate OTP Button
                      CustomeButton(
                        text: 'Next',
                        colour: AppColors.primary,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.pushNamed(RouteConstants.preferenceScreen);
                          }
                          // controller.setEmail(passportController.text);
                          // Call OTP generation logic
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
