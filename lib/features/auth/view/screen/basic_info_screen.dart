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

class BasicInfoScreen extends StatefulWidget {
  const BasicInfoScreen({super.key});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final CreateProfileController controller = Get.put(CreateProfileController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Background Image
          Image.asset(
            AppImages.auth_bg,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),

          /// back icon
          Positioned(
            top: height * 0.08,
            left: width * 0.07,
            child: GestureDetector(
              onTap: () => context.pop(),
              child: SvgPicture.asset(
                AppSvgs.back_icon,
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),

          /// header text
          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: AppTextPoppins(
              text: 'Create Your Account',
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),

          /// bottom white container
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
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
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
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
                        color: Colors.black54,
                      ),
                      const SizedBox(height: 30),

                      /// Name Field
                      CustomTextField(
                        hintText: 'Enter your name',
                        label: 'Name',
                        controller: controller.nameController,
                        validator: Validator.validateName,
                        borderColor: AppColors.grey,
                      ),
                      SizedBox(height: AppRes.height * 0.03),

                      /// Age Field
                      CustomTextField(
                        hintText: 'Enter your age',
                        label: 'Your Age',
                        controller: controller.ageController,
                        validator: Validator.nullValidator,
                        keyboardType: TextInputType.number,
                        borderColor: AppColors.grey,
                      ),
                      SizedBox(height: AppRes.height * 0.03),

                      /// Gender Dropdown
                      CustomExpandedDropdown(
                        validator: Validator.nullValidator,
                        title: 'Gender',
                        controller: controller.genderController,
                        buttonWidth: width * .9,
                        buttonHeight: width * .12,
                        listOfItems: controller.genders,
                        hintText: 'Gender',
                      ),

                      SizedBox(height: AppRes.height * 0.15),

                      /// Next Button
                      CustomeButton(
                        text: 'Next',
                        colour: AppColors.primary,
                        onPressed: () {
                          print(controller.nameController.text);
                          print(controller.ageController.text);
                          print(
                              controller.genderController.valueSelected.value);
                          if (!_formKey.currentState!.validate()) {
                            return;
                          }
                          context.pushNamed(
                              RouteConstants.customTravelDetailScreen);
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
