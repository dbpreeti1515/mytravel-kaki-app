// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_up_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class SignupController extends GetxController {
  var email = ''.obs;

  //---------------------------------------controller-----------------------------------
  TextEditingController emailController = TextEditingController();

  //---------------------------------------Helper func------------------------------------
  void clearControllers() {
    emailController.clear();
  }

  void setEmail(String value) {
    email.value = value;
  }

  //--------------------------------------dep---------------------------------------
  final AuthRepo authRepo = AuthRepo();
  // final UserPreferences prefs = UserPreferences();

  // List to store selected preferences
  RxList<String> selectedPreferences = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String preference) {
    if (selectedPreferences.contains(preference)) {
      selectedPreferences.remove(preference); // Deselect if already selected
    } else {
      selectedPreferences.add(preference); // Add to selected preferences
    }
  }

// Additional functions like OTP generation can go here.

//---------------------------------------Api Call-----------------------------------------
  Future<void> signUpUser(BuildContext context) async {
    context.loaderOverlay.show();

    final body = {
      "email": emailController.text.trim(),
      "deviceToken": "x",
    };

    try {
      final value = await authRepo.signUp(body);
      final signUpModel = SignUpModel.fromJson(value);
      final userData = signUpModel.data;

      if (signUpModel.status == true && userData != null) {
        // ✅ Success
        log("Signup Success");
        log("User Email: ${userData.email}");
        log("Data: ${signUpModel.data?.toJson()}");

        // Navigate
        context.goNamed(RouteConstants.emailVerificationScreen,
            extra: emailController.text);

        Fluttertoast.showToast(
          msg: signUpModel.message ?? "OTP sent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
        clearControllers();
      } else {
        Fluttertoast.showToast(
          msg: signUpModel.message ?? "Sign up failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      // ❌ Error
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in signup: $e $stackTrace");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  //---------------------------------------dispose-----------------------------------------
  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
