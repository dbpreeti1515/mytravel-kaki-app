// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/constants/app_lists.dart';
import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/validators/validators.dart';
import '../../controller/edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        Get.delete<EditProfileController>();
      },
      child: Scaffold(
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
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      label: 'Name',
                      hintText: 'Enter your name',
                      controller: controller.nameController,
                      keyboardType: TextInputType.name,
                      validator: Validator.validateName,
                    ),

                    SizedBox(height: height * 0.015),
                    CustomTextField(
                        label: 'Email',
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: Validator.validateEmail,
                        //  readOnly: false,
                        suffixIcon: Icon(
                          Icons.lock_outline,
                          color: AppColors.black.withAlpha((255 * 0.8).round()),
                        )),
                    SizedBox(height: height * 0.015),
                    CustomTextField(
                      label: 'Address',
                      controller: controller.addressController,
                      keyboardType: TextInputType.streetAddress,
                      maxLines: 2,
                      // validator: Validator.validateAddress,
                    ),
                    SizedBox(height: height * 0.015),
                    CustomExpandedDropdown(
                      validator: Validator.nullValidator,
                      title: 'Nationality',
                      controller: controller.nationallityController,
                      buttonWidth: width * .9,
                      hintText: 'Select Country',
                      buttonHeight: width * .12,
                      listOfItems: AppLists.nationality,
                      onChanged: (value) {
                        controller.selectedNationality(value);
                        controller.passportController.clear();
                        controller.icPassController.clear();
                      },
                    ),
                    SizedBox(height: height * 0.015),
                    Obx(() {
                      final isMalaysia =
                          controller.selectedNationality.value == 'Malaysia';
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

                    SizedBox(height: height * 0.15),
                    // SaveButton(),
                    AppButton(
                      text: 'Save',
                      onTap: () {
                        log("name---------------  ${controller.nameController.text}");
                        log("---------------------------${_formKey.currentState!.validate()}");
                        if (!_formKey.currentState!.validate()) {
                          log("____________________ttttt");
                          return;
                        }
                        controller.profileUpdate(context);
                      },
                      buttonColor: AppColors.primary,
                      fontColor: AppColors.white,
                      borderRadiuss: width * .03,
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
