// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/features/auth/models/create_profile_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/helper/date_formatter.dart';

class CreateProfileController extends GetxController {
  // ----------------------Variables----------------------
  final selectedNationality = ''.obs;
  final PreferenceScreenController preferenceScreenController =
      Get.put(PreferenceScreenController());

  // ----------------------Controllers----------------------
  final TextEditingController nameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController icPassController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final DropdownController genderController = DropdownController();
  final DropdownController nationalityController = DropdownController();

  // ----------------------Helper Functions -----------------------

// for change ic and passport number in labal and hint text
  void selectNationality(String option) {
    selectedNationality.value = option;
    nationalityController.selectOption(option);
    icPassController.clear();
    passportController.clear();
  }

  // for clear the controllers
  void clearControllers() {
    nameController.clear();
    dobController.clear();
    addressController.clear();
    genderController.closeDropdown();
    nationalityController.closeDropdown();
    preferenceScreenController.selectedPreferences.clear();
  }

  // -------------------------Variables----------------------
  final List<String> genders = [
    'Male',
    'Female',
    'Other',
  ];

  //--------------------------------------dep---------------------------------------
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  // ------------------- Api Calling---------------------
  Future<void> createUserProfile(BuildContext context) async {
    context.loaderOverlay.show();

    final hasIC = icPassController.text.trim().isNotEmpty;
    final hasPassport = passportController.text.trim().isNotEmpty;
    final dobForBackend = convertDOBToBackendFormat(dobController.text.trim());

    final body = {
      "name": nameController.text.capitalize.toString(),
      "dateOfBirth": dobForBackend,
      "gender": genderController.valueSelected.value,
      "nationality": nationalityController.valueSelected.value,
      "address": addressController.text.trim(),
      "passportNumber": hasPassport ? passportController.text.trim() : "",
      "icNumber": hasIC ? icPassController.text.trim() : "",
      "travelExperienceCategories":
          preferenceScreenController.selectedPreferences,
    };

    try {
      final result = await authRepo.createProfile(body);
      final createProfileModel = CreateProfileModel.fromJson(result);
      if (createProfileModel.status == true) {
        await prefs.setIsLoggedIn(true);
        Fluttertoast.showToast(
          msg: createProfileModel.message ?? 'Profile created',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        if (context.mounted) {
          context.goNamed(RouteConstants.bottomNavBar);
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      log(e.toString());
    } finally {
      context.loaderOverlay.hide();
    }
  }

  Future<void> getAllCategories() async {
    try {
      final response = await authRepo.getAllCategories();
      if (response['status'] == true) {
        final categories = response['data'];
        log(categories.toString());
      } else {
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Failed to fetch categories',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      log(e.toString());
    }
  }
}
