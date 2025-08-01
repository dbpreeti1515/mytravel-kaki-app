import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/create_profile_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/enums/app_enums.dart';

class CreateProfileController extends GetxController {
  // ----------------------Variables----------------------
  final selectedNationality = ''.obs;

  // ----------------------Controllers----------------------
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController icNumberController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final DropdownController genderController = DropdownController();
  final DropdownController nationalityDropdownController = DropdownController();

  // Toggle selection of preferences
  final RxList<String> selectedPreferences = <String>[].obs;

  // Preference data

  List<Map<String, String>> preferences = [
    {
      "title": PreferenceEnum.nature.name,
      "id": "6870e30d21132b4d152a9f31",
      "icon": AppSvgs.nature
    },
    {
      "title": PreferenceEnum.adventure.name,
      "id": "6870e48521132b4d152a9f34",
      "icon": AppSvgs.adventure
    },
    {
      "title": PreferenceEnum.culture.name,
      "id": "6889c163761ac2ba362ae6c2",
      "icon": AppSvgs.culture
    },
    {
      "title": PreferenceEnum.sightseeing.name,
      "id": "6870e30d21132b4d152a9f34",
      "icon": AppSvgs.sightseeing
    },
    {
      "title": PreferenceEnum.luxury.name,
      "id": "6889c248761ac2ba362ae6c4",
      "icon": AppSvgs.luxury
    },
    {
      "title": PreferenceEnum.religious.name,
      "id": "6889c22c761ac2ba362ae6c3",
      "icon": AppSvgs.religious
    }
  ];

  // ----------------------Helper Functions -----------------------

// for change ic and passport number in labal and hint text
  void selectNationality(String option) {
    selectedNationality.value = option;
    nationalityDropdownController.selectOption(option);
    nationalityDropdownController.toggleDropdown();
  }

  void togglePreference(String title) {
    final preference = preferences.firstWhereOrNull((e) => e['title'] == title);
    if (preference == null) return;

    final id = preference['id']!;
    if (selectedPreferences.contains(id)) {
      selectedPreferences.remove(id);
    } else {
      selectedPreferences.add(id);
    }
  }

  bool isSelected(String title) {
    final preference = preferences.firstWhereOrNull((e) => e['title'] == title);
    if (preference == null) return false;
    return selectedPreferences.contains(preference['id']);
  }

  // for clear the controllers
  void clearControllers() {
    nameController.clear();
    ageController.clear();
    passportController.clear();
    addressController.clear();
    genderController.closeDropdown();
    nationalityDropdownController.closeDropdown();
    selectedPreferences.clear();
  }

  // -------------------------Variables----------------------
  final List<String> genders = [
    'Male',
    'Female',
    'Other',
  ];
  final List<String> nationality = [
    'America',
    'Malesia',
    'Alaska',
  ];

  //--------------------------------------dep---------------------------------------
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  // -----------------------------------for Generate a token----------------------

  // ------------------- Api Calling---------------------
  Future<void> createUserProfile(BuildContext context) async {
    context.loaderOverlay.show();

    final body = {
      "name": nameController.text.trim(),
      "age": int.tryParse(ageController.text.trim()),
      "gender": genderController.valueSelected.value,
      "nationality": nationalityDropdownController.valueSelected.value,
      "address": addressController.text.trim(),
      "passportNumber": passportController.text.trim().isEmpty
          ? '2323232'
          : passportController.text.trim(),
      "icNumber": icNumberController.text.trim().isEmpty
          ? '3443334323'
          : icNumberController.text.trim(),
      "travelExperienceCategories": selectedPreferences,
    };

    try {
      final result = await authRepo.createProfile(body,
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2ODhjNjY1OGRiNDM1OWEyNzUwMjdkODciLCJlbWFpbCI6ImpvZmFrODUwMzBAZGV2ZGlncy5jb20iLCJpYXQiOjE3NTQwMzE3MzYsImV4cCI6MTc1NjYyMzczNn0.3kKDkBxQAM0-FlNawlIAiz1ZEo_NZa8kuCuScAlFbFM'); // token is not take this is null currently

      final createProfileModel = CreateProfileModel.fromJson(result);

      Fluttertoast.showToast(
        msg: createProfileModel.message ?? 'Profile created"',
        backgroundColor: AppColors.green,
        textColor: Colors.white,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
