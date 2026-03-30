// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/navigation/controller/bottom_nav_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/models/delete_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/update_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/features/profile/view/widgets/profile_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';

class EditProfileController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();
  final ProfileController currentUserController = Get.find<ProfileController>();
  // ---------------------- State ---------------------

  RxBool isLoading = false.obs;
  final selectedNationality = ''.obs;

  RxList<String> selectedPreferenceIds = <String>[].obs;

  // final List<String> nationality = ['America', 'Malaysia', 'Alaska', 'India'];

// --------------------------Helper Functions --------------------------

  @override
  void onInit() {
    super.onInit();
    setUserProfileData();
    ever(currentUserController.userData, (user) {
      if (user != null && user.name != null) {
        nameController.text = user.name ?? "";
        emailController.text = user.email ?? "";
        addressController.text = user.address ?? "";
        selectedPreferenceIds.value = user.travelExperienceCategories ?? [];
        passportController.text = user.passportNumber ?? "";
        icPassController.text = user.icNumber ?? '';
        selectedNationality.value = user.nationality ?? '';
        nationallityController.selectOption(user.nationality ?? '');
      }
    });
  }

  void selectNationality(String option) {
    selectedNationality.value = option;
    nationallityController.selectOption(option);
    icPassController.clear();
    passportController.clear();
  }

  void togglePreference(String id) {
    if (selectedPreferenceIds.contains(id)) {
      selectedPreferenceIds.remove(id);
    } else {
      selectedPreferenceIds.add(id);
    }
  }

  void resetToSavedPreferences() {
    final currentUser = currentUserController.userData.value;
    if (currentUser != null && currentUser.travelExperienceCategories != null) {
      selectedPreferenceIds.value =
          List<String>.from(currentUser.travelExperienceCategories ?? []);
    } else {
      selectedPreferenceIds.clear();
    }
  }

  void setUserProfileData() {
    final profile = currentUserController.userData.value;

    if (profile != null) {
      nameController.text = profile.name ?? '';
      emailController.text = profile.email ?? '';
      addressController.text = profile.address ?? '';
      final bool isMalaysia = profile.nationality?.toLowerCase() == "malaysia";
      passportController.text =
          isMalaysia ? profile.icNumber ?? '' : profile.passportNumber ?? '';
      selectedPreferenceIds.value = profile.travelExperienceCategories ?? [];
      icPassController.text = profile.icNumber ?? '';
      selectedNationality.value = profile.nationality ?? '';
      nationallityController.selectOption(profile.nationality ?? '');
    }
  }

  // ---------------------- Controllers ---------------------
  final DropdownController nationallityController = DropdownController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController icPassController = TextEditingController();
  final TextEditingController messegeController = TextEditingController();

  // ---------------------- Dependencies ---------------------
  final ProfileRepo profileRepo = ProfileRepo();
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  // ---------------------- Update Profile ---------------------
  Future<void> profileUpdate(BuildContext context) async {
    context.loaderOverlay.show();
    final isMalaysia = nationallityController.valueSelected.value == 'Malaysia';
    final body = {
      "name": nameController.text.capitalize.toString(),
      "email": emailController.text.trim(),
      "address": addressController.text.trim(),
      "nationality": nationallityController.valueSelected.value,
      "passportNumber": isMalaysia ? "" : passportController.text.trim(),
      "icNumber": isMalaysia ? icPassController.text.trim() : "",
    };

    try {
      final value = await profileRepo.updateProfile(body);
      log(body.toString());
      final updateProfileModel = UpdateProfileModel.fromJson(value);

      if (updateProfileModel.status == true) {
        currentUserController.userData.update((user) {
          if (user != null) {
            user.name = nameController.text.capitalize.toString();
            user.email = emailController.text.trim();
            user.address = addressController.text.trim();
            user.nationality = nationallityController.valueSelected.value;
            user.passportNumber =
                isMalaysia ? "" : passportController.text.trim();
            user.icNumber = isMalaysia ? icPassController.text.trim() : "";
          }
        });
        await currentUserController.fetchUserProfile();
        await Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Profile updated successfully!',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        context.pop();
      } else {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Failed to update profile.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
      // Fluttertoast.showToast(
      //   msg: e.toString().replaceAll("Error During Communication", '').trim(),
      //   backgroundColor: AppColors.redColor,
      //   textColor: Colors.white,
      // );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // ---------------------- Update Preferences ---------------------
  Future<void> updatePreferences(BuildContext context) async {
    context.loaderOverlay.show();
    final profile = currentUserController.userData.value;
    final isMalaysia = nationallityController.valueSelected.value == 'Malaysia';

    final body = {
      "name": profile?.name ?? '',
      "email": profile?.email ?? '',
      "address": profile?.address ?? '',
      "nationality": profile?.nationality ?? '',
      "passportNumber": isMalaysia ? '' : profile?.passportNumber ?? '',
      "icNumber": isMalaysia ? profile?.icNumber ?? '' : '',
      "travelExperienceCategories": selectedPreferenceIds
    };
    try {
      final value = await profileRepo.updatePreferences(body);
      log(body.toString());
      final updateProfileModel = UpdateProfileModel.fromJson(value);
      if (updateProfileModel.status == true) {
        Fluttertoast.showToast(
          msg: 'Preferences updated successfully!',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        await currentUserController.fetchUserProfile();
        resetToSavedPreferences();
        await homeController.getCategory();
        context.pop();
      } else {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Failed to update profile.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // For Delete Account
  Future<void> deleteAccount(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      final response = await profileRepo.deleteUserProfile();
      final model = DeleteUserProfile.fromJson(response);

      if (model.status == true) {
        prefs.removeIsLoggedIn();
        Get.deleteAll();
        await prefs.setIsLoggedIn(false);
        await prefs.clearAll();
        Fluttertoast.showToast(
          msg: model.message ?? 'Account deleted successfully!.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        context.goNamed(RouteConstants.signUpScreen);
      }
    } catch (e, stackTrace) {
      log('************************${stackTrace.toString()}');
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for Log out
  Future<void> logOutAccount(
    BuildContext context, {
    bool isGuest = false,
  }) async {
    context.loaderOverlay.show();
    bool logoutSuccessToastShown = false;

    try {
      final response = await authRepo.logOut();

      if (!isGuest) {
        if (response['status'] == true) {
          Fluttertoast.showToast(
            msg: response['message'] ?? 'Logout successfully!',
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
          logoutSuccessToastShown = true;
        }
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Session expired. Logging out...",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      logoutSuccessToastShown = true;
    }

    if (!isGuest) {
      if (!logoutSuccessToastShown) {
        Fluttertoast.showToast(
          msg: "Logout successfully!",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    }
    // Clear local data
    await prefs.clearAll();
    prefs.removeIsLoggedIn();
    prefs.removeToken();
    prefs.removeUserData();
    await prefs.setIsFirstTime(true);

    Get.deleteAll();

    // 🔀 Conditional navigation
    if (isGuest) {
      context.goNamed(RouteConstants.signUpScreen);
    } else {
      context.goNamed(RouteConstants.signInScreen);
    }

    context.loaderOverlay.hide();
  }

// for Help and Support
  Future<void> submitHelpAndSupport(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      final body = {"message": messegeController.text.trim()};
      final response = await profileRepo.helpAndSupport(body);

      if (response['status'] == true) {
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Support message sent successfully',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        ProfileBottomSheets.helpAndSupportDialog(
          context,
          onTap: () {
            Get.find<NavigationMenuController>().onItemTapped(0);
            context.goNamed(RouteConstants.bottomNavBar);
          },
        );
        messegeController.clear();
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
