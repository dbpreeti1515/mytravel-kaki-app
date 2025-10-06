import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/models/common_models/cms_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/delete_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/models/update_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/features/profile/view/widgets/profile_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/enums/app_enums.dart';

class EditProfileController extends GetxController {
  final HomeController homeController = Get.find<HomeController>();
  final ProfileController currentUserController = Get.find<ProfileController>();
  // ---------------------- State ---------------------

  RxBool isLoading = false.obs;
  final selectedNationality = ''.obs;
  RxString cmsPrivacyHtmlData = ''.obs;
  RxString cmsTermAndConditionHtmlData = ''.obs;
  RxString cmsRefundPolicyHtmlData = ''.obs;
  RxList<String> selectedPreferenceIds = <String>[].obs;

  final List<String> nationality = ['America', 'Malaysia', 'Alaska', 'India'];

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
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "address": addressController.text.trim(),
      "nationality": nationallityController.valueSelected.value,
      "passportNumber": isMalaysia ? "" : passportController.text.trim(),
      "icNumber": isMalaysia ? icPassController.text.trim() : "",
    };
    try {
      final value = await profileRepo.updateProfile(body);
      print(body);
      final updateProfileModel = UpdateProfileModel.fromJson(value);

      if (updateProfileModel.status == true) {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Profile updated successfully!',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        await currentUserController.fetchUserProfile();

        context.pop();
      } else {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Failed to update profile.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("************************${e.toString()} ${stackTrace.toString()}");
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
      print(body);
      final updateProfileModel = UpdateProfileModel.fromJson(value);
      if (updateProfileModel.status == true) {
        Fluttertoast.showToast(
          msg: 'Preferences updated successfully!',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        // await currentUserController.fetchUserProfile();
        await homeController.getCategory();
        context.pop();
      } else {
        Fluttertoast.showToast(
          msg: updateProfileModel.message ?? 'Failed to update profile.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("************************${e.toString()} ${stackTrace.toString()}");

      // Fluttertoast.showToast(
      //   msg: e
      //       .toString()
      //       .replaceAll("Error During Communication", 'replace')
      //       .trim(),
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
      print("************************${e.toString()} ${stackTrace.toString()}");

      // Fluttertoast.showToast(
      //   msg: e.toString().replaceAll("Error During Communication", '').trim(),
      //   backgroundColor: AppColors.redColor,
      //   textColor: Colors.white,
      // );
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
      print("************************${e.toString()} ${stackTrace.toString()}");
      // Fluttertoast.showToast(
      //   msg: e.toString().replaceAll("Error During Communication", '').trim(),
      //   backgroundColor: AppColors.redColor,
      //   textColor: Colors.white,
      // );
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
      print('************************${stackTrace.toString()}');
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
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
        await prefs.setIsFirstTime(true);
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Logout successfully!.',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        Get.deleteAll();
        context.goNamed(RouteConstants.signInScreen);
        // context.goNamed(RouteConstants.onBoarding);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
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
            context.goNamed(
              RouteConstants.bottomNavBar,
            );
          },
        );
        messegeController.clear();
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for Refund Policy
  Future<void> refundPolicy(BuildContext context) async {
    context.pushNamed(RouteConstants.refundPolicy);
    context.loaderOverlay.show();

    try {
      final response = await profileRepo.getRefundPolicy();

      if (response['status'] == true && response['data'] != null) {
        cmsRefundPolicyHtmlData.value = response['data'];
      }
    } catch (e, stackTrace) {
      print("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
