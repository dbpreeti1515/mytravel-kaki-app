import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/profile/models/user_profile_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final userData = Rxn<UserProfileData>();
  final ProfileRepo profileRepo = ProfileRepo();
  final UserPreferences pref = UserPreferences();

  RxBool isProfileUpdate = false.obs;
  RxBool isLoading = false.obs;
  RxBool isInitilized = false.obs;
  RxBool onInitRun = false.obs;
  XFile? pickedImage;
  var profileImagePath = ''.obs;

  // Fetch User Profile
  Future<void> fetchUserProfile() async {
    try {
      final response = await profileRepo.getUserProfile();
      final profile = UserProfileModel.fromJson(response);
      if (profile.status == true && profile.data != null) {
        userData.value = profile.data;
      }
    } catch (e) {
      print("Error fetching profile: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    }
  }

  Future<void> pickImages(BuildContext context, ImageSource imageSource) async {
    pickedImage = await ImagePicker().pickImage(source: imageSource);

    if (pickedImage != null) {
      profileImagePath.value = pickedImage!.path;
      int sizeInBytes = await pickedImage!.length();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print("Picked image size: ${sizeInMb.toStringAsFixed(2)} MB");
      if (sizeInMb > 2) {
        Fluttertoast.showToast(
          msg:
              "Image size is greater than 2 MB. Please choose a smaller image.",
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      } else {
        // ✅ Call API if size <= 2 MB
        updateProfilePicture(context);
      }
    }
  }

  // Update profile picture (PATCH)
  Future<void> updateProfilePicture(BuildContext context) async {
    if (pickedImage == null) {
      Fluttertoast.showToast(
        msg: "Please pick an image first",
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      return;
    }

    try {
      context.loaderOverlay.show();

      // Wait for the future to resolve
      final request = await profileRepo.updateProfilePicture(pickedImage!);

      if (request["status"] == true) {
        await fetchUserProfile();
        Fluttertoast.showToast(
          msg: "Profile picture updated successfully",
          backgroundColor: AppColors.greenColor,
          textColor: AppColors.white,
        );
      } else {
        Fluttertoast.showToast(
          msg: request["message"] ?? "Failed to update profile picture",
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      print(
          "---------------------------- Stack Trace: ${stackTrace.toString()}");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  @override
  Future<void> onInit() async {
    fetchUserProfile();
    super.onInit();
  }

  @override
  void onClose() {
    pickedImage = null;
    super.onClose();
  }
}
