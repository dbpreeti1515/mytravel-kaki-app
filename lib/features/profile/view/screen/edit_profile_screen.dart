// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/components/textfeild/app_textfeild.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/validators/validators.dart';
import '../controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});
  final controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Personal Info',
          )),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, vertical: height * 0.025),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomTextField(
                  label: 'Name',
                  controller: controller.nameController,
                  keyboardType: TextInputType.name,
                  validator: (value) => Validator.validateName(value),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  label: 'Email',
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => Validator.validateEmail(value),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  label: 'Address',
                  controller: controller.addressController,
                  keyboardType: TextInputType.streetAddress,
                  maxLines: 2,
                ),
                SizedBox(height: height * 0.015),
                CustomDropDown(),
                SizedBox(height: height * 0.015),
                CustomTextField(
                    label: 'Passport Number',
                    controller: controller.passportController),
                SizedBox(height: height * 0.2),
                SaveButton(),
              ],
            ),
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

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({super.key});

  @override
  Widget build(BuildContext context) {
    // final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    RxString selectedNationality = 'America'.obs;
    final List<String> nationalities = [
      'America',
      'Malaysia',
      'India',
      'Japan',
      'France'
    ];

    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Nationality',
              style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(
                width: width * 0.0035,
                color: AppColors.black.withOpacity(0.5),
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<String>(
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
              ),
              isExpanded: true,
              value: selectedNationality.value,
              underline: const SizedBox(),
              items: nationalities
                  .map((nation) => DropdownMenuItem(
                        value: nation,
                        child: Text(nation),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  selectedNationality.value = value;
                }
              },
            ),
          ),
        ],
      );
    });
  }
}

class CustomTextField extends StatelessWidget {
  CustomTextField(
      {super.key,
      this.maxLines,
      required this.label,
      required this.controller,
      this.keyboardType,
      this.validator});
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  int? maxLines;

  @override
  Widget build(BuildContext context) {
    // final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextPoppins(
          text: label,
          fontWeight: FontWeight.w400,
          fontSize: width * 0.036,
        ),
        const SizedBox(height: 6),
        AppTextField(
          isBorder: true,
          controller: controller,
          maxLines: maxLines ?? 1,
          keyboardType: keyboardType ?? TextInputType.text,
          validator: validator ?? Validator.nullValidator,

          // contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          //border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ],
    );
  }
}
