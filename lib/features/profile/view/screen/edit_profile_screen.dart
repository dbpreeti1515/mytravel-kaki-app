// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_textfield.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/validators/validators.dart';
import '../../controller/edit_profile_controller.dart';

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
                CustomExpandedDropdown(
                  validator: Validator.nullValidator,
                  title: 'Gender',
                  controller: controller.nationallityController,
                  buttonWidth: width * .9,
                  buttonHeight: width * .12,
                  listOfItems: controller.nationality,
                  hintText: 'Nationality',
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                    label: 'Passport Number',
                    controller: controller.passportController),
                SizedBox(height: height * 0.2),
                // SaveButton(),
                AppButton(
                  text: 'Save',
                  onTap: () {},
                  buttonColor: AppColors.primary,
                  fontColor: AppColors.white,
                  borderRadiuss: width * .03,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
