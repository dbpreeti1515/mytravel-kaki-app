import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/profile/models/update_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/user_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/enums/app_enums.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class PreferenceScreenController extends GetxController {
  // ---------------------Variables-----------------------------
  RxList<String> selectedPreferenceIds = <String>[].obs; // store IDs here4

  // --------------------Controllers ------------------------------

  final DropdownController nationallityController = DropdownController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController icPassController = TextEditingController();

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

  final ProfileRepo profileRepo = ProfileRepo();

  //-------------------------Helper Functions ------------------------------

  void setInitialSelected(List<String> ids) {
    selectedPreferenceIds.assignAll(ids);
  }

  // Toggle preference by ID
  void togglePreference(String id) {
    if (selectedPreferenceIds.contains(id)) {
      selectedPreferenceIds.remove(id);
    } else {
      selectedPreferenceIds.add(id);
    }
  }

// -----------------------------------------Api Calling ----------------------------

// for getting preference list from get api
  Future<void> getPreferences(BuildContext context) async {
    context.pushNamed(RouteConstants.editPreference);
    try {
      context.loaderOverlay.show();
      final response = await profileRepo.getUserProfile();
      final userData = UserProfileModel.fromJson(response);

      if (userData.status == true && userData.data != null) {
        final profile = userData.data!;
        nameController.text = profile.name ?? '';
        emailController.text = profile.email ?? '';
        passportController.text = profile.passportNumber ?? '';
        icPassController.text = profile.icNumber ?? '';
        nationallityController.valueSelected.value = profile.nationality ?? '';
        final validSelected = profile.travelExperienceCategories!
            .where((catId) => preferences.any((pref) => pref['id'] == catId))
            .toList();

        selectedPreferenceIds.assignAll(validSelected);
      } else {
        Fluttertoast.showToast(
          msg: userData.message ?? 'Failed to fetch profile.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("Error fetching user profile: $e $stackTrace");
      Fluttertoast.showToast(
        msg: "Something went wrong",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for Update preference list from get api
  Future<void> updatePreferences(BuildContext context) async {
    context.loaderOverlay.show();
    final isMalaysia = nationallityController.valueSelected.value == 'Malesia';
    final body = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "address": addressController.text.trim(),
      "nationality": nationallityController.valueSelected.value,
      "passportNumber": isMalaysia
          ? icPassController.text.trim()
          : passportController.text.trim(),
      "travelExperienceCategories": selectedPreferenceIds
    };
    try {
      final value = await profileRepo.updatePreferences(body);
      print(body);
      final updateProfileModel = UpdateProfileModel.fromJson(value);
      if (updateProfileModel.status == true) {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Profile updated successfully!',
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        context.pop();
      } else {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Failed to update profile.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(
        msg: stackTrace.toString(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
