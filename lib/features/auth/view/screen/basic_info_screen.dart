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

class BasicInfoScreen extends StatelessWidget {
  final CreateProfileController controller = Get.put(CreateProfileController());
  late var formKey = GlobalKey<FormState>();

  BasicInfoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (already provided)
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
                        text: 'Basic Information',
                        fontSize: AppSizer.fontSize16,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: height * 0.01),
                      AppTextPoppins(
                          text:
                              'Share your essential information so we can customize your travel recommendations!',
                          fontSize: AppSizer.fontSize12,
                          color: Colors.black54),
                      SizedBox(height: 30),
                      // Email Field
                      CustomTextField(
                        hintText: 'Enter your name',
                        label: 'Name',
                        controller: controller.nameController,
                        validator: Validator.validateName,
                        borderColor: AppColors.grey,
                      ),
                      SizedBox(
                        height: AppRes.height * 0.03,
                      ), // Email Field
                      CustomTextField(
                        hintText: 'Enter your age',
                        label: 'Your Age',
                        controller: controller.ageController,
                        validator: Validator.nullValidator,
                        keyboardType: TextInputType.number,
                        borderColor: AppColors.grey,
                      ),
                      SizedBox(
                        height: AppRes.height * 0.03,
                      ),
                      CustomExpandedDropdown(
                        validator: Validator.nullValidator,
                        title: 'Gender',
                        controller: controller.genderController,
                        buttonWidth: width * .9,
                        buttonHeight: width * .12,
                        listOfItems: controller.genders,
                        hintText: 'Gender',
                      ),

                      SizedBox(
                        height: AppRes.height * 0.15,
                      ),
                      // Generate OTP Button
                      CustomeButton(
                        text: 'Next',
                        colour: AppColors.primary,
                        onPressed: () {
                          print('pressed');
                          print(
                              "name: ${controller.nameController.text} || dropdown: ${controller.genderController.valueSelected.value} || age ${controller.ageController.text}");
                          if (formKey.currentState!.validate()) {
                            print("Continue pressed");
                            context.pushNamed(
                                RouteConstants.customTravelDetailScreen);
                          }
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
