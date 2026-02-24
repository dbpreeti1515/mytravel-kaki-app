import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/helper/date_formatter.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class BasicInfoScreen extends StatefulWidget {
  final String? userName;
  const BasicInfoScreen({super.key, this.userName});

  @override
  State<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final CreateProfileController controller = Get.put(CreateProfileController());

  bool isValidationDisabled = false;

  @override
  void initState() {
    super.initState();
    getInvalidStatus();
    if (widget.userName != null) {
      controller.nameController.text = widget.userName ?? '';
    }
  }

  void getInvalidStatus() async {
    final doc = await FirebaseFirestore.instance
        .collection('invalidation')
        .doc('validation')
        .get();

    setState(() {
      isValidationDisabled = doc.data()?['invalid'] ?? false;
    });
  }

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
            AppImages.authBg,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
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
              child: AnimatedPadding(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextPoppins(
                          text: 'Basic Information',
                          fontSize: AppSizer.fontSize16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.01),
                        AppTextPoppins(
                          text:
                              'Share your essential information for us to curate your travel experience.',
                          fontSize: AppSizer.fontSize12,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 30),

                        /// Name Field
                        CustomTextField(
                          hintText: 'Enter your name',
                          label: 'Name',
                          controller: controller.nameController,
                          validator: (value) {
                            if (isValidationDisabled) return null;
                            return Validator.validateName(value);
                          },
                          borderColor: AppColors.grey,
                        ),
                        SizedBox(height: AppRes.height * 0.03),

                        /// Age Field
                        CustomTextField(
                          hintText: 'DD/MM/YYYY',
                          label: 'Date of Birth',
                          controller: controller.dobController,
                          validator: (value) {
                            if (isValidationDisabled) return null;
                            return Validator.validateDOB(value);
                          },
                          keyboardType: TextInputType.number,
                          borderColor: AppColors.grey,
                          inputFormatters: [
                            DateInputFormatter(),
                            LengthLimitingTextInputFormatter(10),
                          ],
                        ),
                        SizedBox(height: AppRes.height * 0.03),

                        /// Gender Dropdown
                        CustomExpandedDropdown(
                          validator: (value) {
                            if (isValidationDisabled) return null;
                            return Validator.nullValidator(value);
                          },
                          title: 'Gender',
                          controller: controller.genderController,
                          buttonWidth: width * .9,
                          buttonHeight: width * .12,
                          listOfItems: controller.genders,
                          hintText: 'Gender',
                        ),

                        SizedBox(height: AppRes.width * 0.15),

                        /// Next Button
                        CustomeButton(
                          text: 'Next',
                          colour: AppColors.primary,
                          onPressed: () {
                            log(controller.nameController.text);
                            log(controller.dobController.text);
                            log(controller
                                .genderController.valueSelected.value);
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
          ),
        ],
      ),
    );
  }
}
