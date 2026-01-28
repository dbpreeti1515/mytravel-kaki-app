// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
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
  final UserPreferences prefs = UserPreferences();

// Additional functions like OTP generation can go here.

//---------------------------------------Api Call-----------------------------------------
  Future<void> signUpUser(BuildContext context) async {
    context.loaderOverlay.show();

    final String token = await FirebaseMessaging.instance.getToken() ?? '';

    log("-------------------------Device Token: $token  \n  email ${emailController.text}");

    final body = {
      "email": emailController.text.trim(),
      "deviceToken": token,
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
        if (context.mounted) {
          context.pushNamed(RouteConstants.emailVerificationScreen,
              extra: emailController.text);
        }

        Fluttertoast.showToast(
          msg: signUpModel.message ?? "OTP sent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
        // clearControllers();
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
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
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

  //-------------------------- For Guest Login --------------------------
  Future<void> continueAsGuest(BuildContext context) async {
    context.loaderOverlay.show();

    final String token = await FirebaseMessaging.instance.getToken() ?? '';

    log("-------------------------Device Token: $token  \n  email ${emailController.text}");
    final body = {
      "email": 'dbpramodtomar@gmail.com',
      "deviceToken": 'xyz',
    };

    try {
      log("-------------------------Function is here--- try");
      final value = await authRepo.signIn(body);
      log("value: $value['status']");

      final signInModel = SignInModel.fromJson(value);
      final userData = signInModel.data;

      log("-------------------------status: ${signInModel.status}");

      if (signInModel.status == true && userData != null) {
        await prefs.setToken(userData.token!);
        await prefs.setUserId(userData.sId!);
        await prefs.setIsFirstTimeFalse();
        prefs.setIsLoggedIn(true);
        if (context.mounted) {
          context.goNamed(RouteConstants.bottomNavBar);
        }
      } else {
        Fluttertoast.showToast(
          msg: signInModel.message ?? "User is deactivated",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e) {
      if (context.mounted) {
        Fluttertoast.showToast(
          msg: e.toString().replaceAll("Error During Communication", '').trim(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
