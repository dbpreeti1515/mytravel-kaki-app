import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/models/common_models/cms_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/delete_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/update_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/user_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class EditProfileController extends GetxController {
  // ---------------------- State ---------------------

  final userProfile = Rxn<UserProfileData>();

  RxBool isLoading = false.obs;
  final selectedNationality = ''.obs;
  RxString cmsPrivacyHtmlData = ''.obs;
  RxString cmsTermAndConditionHtmlData = ''.obs;

  final List<String> nationality = ['America', 'Malaysia', 'Alaska', 'India'];

  void selectNationality(String option) {
    selectedNationality.value = option;
    nationallityController.selectOption(option);
    icPassController.clear();
    passportController.clear();
  }

  // ---------------------- Controllers ---------------------
  final DropdownController nationallityController = DropdownController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController icPassController = TextEditingController();

  // ---------------------- Dependencies ---------------------
  final ProfileRepo profileRepo = ProfileRepo();
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  // ---------------------- Get User Data ---------------------
  Future<void> getUserData(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      final response = await profileRepo.getUserProfile();
      final userData = UserProfileModel.fromJson(response);
      final isMalaysia =
          nationallityController.valueSelected.value == 'Malaysia';

      if (userData.status == true && userData.data != null) {
        final profile = userData.data!;
        userProfile.value = userData.data!;
        nameController.text = profile.name ?? '';
        emailController.text = profile.email ?? '';
        addressController.text = profile.address ?? '';
        passportController.text =
            isMalaysia ? profile.icNumber ?? '' : profile.passportNumber ?? '';
        icPassController.text = profile.icNumber ?? '';

        selectedNationality.value = profile.nationality ?? '';
        nationallityController.selectOption(profile.nationality ?? '');

        context.pushNamed(RouteConstants.editProfile);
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
        msg: "Something went wrong: $stackTrace",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // ---------------------- Update Profile ---------------------
  Future<void> profileUpdate(BuildContext context) async {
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
    };
    try {
      final value = await profileRepo.updateProfile(body);
      print(body);
      final updateProfileModel = UpdateProfileModel.fromJson(value);

      if (updateProfileModel.status == true) {
        Get.find<ProfileController>().fetchUserProfile();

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
    } catch (e) {
      // Fluttertoast.showToast(
      //   msg: "Something went wrong: $e",
      //   backgroundColor: AppColors.redColor,
      //   textColor: Colors.white,
      // );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// For Getting Privacy policy
  Future<void> privacyPolicy(BuildContext context) async {
    context.pushNamed(RouteConstants.privacyPolicy);
    context.loaderOverlay.show();

    try {
      final response = await profileRepo.getPrivacyPolicy();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsPrivacyHtmlData.value = model.data!;

        // Fluttertoast.showToast(
        //   msg: model.message ?? 'Page fetched successfully.',
        //   backgroundColor: AppColors.green,
        //   textColor: Colors.white,
        // );
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $stackTrace",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  Future<void> termAndCondition(BuildContext context) async {
    context.pushNamed(RouteConstants.termsNConditon);
    context.loaderOverlay.show();

    try {
      final response = await profileRepo.getTermAndCondition();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsTermAndConditionHtmlData.value = model.data!;

        // Fluttertoast.showToast(
        //   msg: model.message ?? 'Page fetched successfully.',
        //   backgroundColor: AppColors.green,
        //   textColor: Colors.white,
        // );
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $stackTrace",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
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
        Fluttertoast.showToast(
          msg: model.message ?? 'Account deleted successfully!.',
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        Get.deleteAll();
        await prefs.setIsLoggedIn(false);
        await prefs.clearAll();
        context.goNamed(RouteConstants.signUpScreen);
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(
        msg: "Something went wrong: $stackTrace",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for Log out
  Future<void> logOutAccount(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      final response = await authRepo.logOut();

      if (response['status'] == true) {
        await prefs.clearAll();
        prefs.removeIsLoggedIn();
        prefs.removeToken();
        prefs.removeUserData();
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Logout successfully!.',
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        Get.deleteAll();
        context.goNamed(RouteConstants.signInScreen);
      }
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
