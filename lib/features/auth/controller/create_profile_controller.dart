import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/create_profile_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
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
  final TextEditingController icPassController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final DropdownController genderController = DropdownController();
  final DropdownController nationalityController = DropdownController();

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
    nationalityController.selectOption(option);
    icPassController.clear();
    passportController.clear();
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
    addressController.clear();
    genderController.closeDropdown();
    nationalityController.closeDropdown();
    selectedPreferences.clear();
  }

  // -------------------------Variables----------------------
  final List<String> genders = [
    'Male',
    'Female',
    'Other',
  ];
  final List<String> nationality = ['America', 'Malaysia', 'Alaska', 'India'];

  //--------------------------------------dep---------------------------------------
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  // -----------------------------------for Generate a token----------------------

  // ------------------- Api Calling---------------------
  Future<void> createUserProfile(BuildContext context) async {
    context.loaderOverlay.show();

    final hasIC = icPassController.text.trim().isNotEmpty;
    final hasPassport = passportController.text.trim().isNotEmpty;

    final body = {
      "name": nameController.text.trim(),
      "age": int.tryParse(ageController.text.trim()),
      "gender": genderController.valueSelected.value,
      "nationality": nationalityController.valueSelected.value,
      "address": addressController.text.trim(),
      "passportNumber":
          hasPassport ? passportController.text.trim() : "000000000",
      "icNumber": hasIC ? icPassController.text.trim() : "000000000",
      "travelExperienceCategories": selectedPreferences,
    };

    try {
      final result = await authRepo.createProfile(body);
      final createProfileModel = CreateProfileModel.fromJson(result);
      if (createProfileModel.status == true) {
        await prefs.setIsLoggedIn(true);
        Fluttertoast.showToast(
          msg: createProfileModel.message ?? 'Profile created',
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        if (context.mounted) {
          context.goNamed(RouteConstants.bottomNavBar);
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      print(e.toString());
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
