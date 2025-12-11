// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/auth/models/verify_otp_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

import '../../../data/datasources/local/user_prefrence.dart';

class SignInOtpController extends GetxController {
  //  ---------------------Controllers-----------------------

  final TextEditingController otpController = TextEditingController();

  //---------------------Helper Functions ------------------------

  void clearControllers() {
    otpController.clear();
  }

  //--------------------------------------Var---------------------------------------

  RxBool hasError = false.obs;
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();
  final formKey = GlobalKey<FormState>();

  //---------------------------------------Api Call-----------------------------------------
  Future<void> verifyOtp(BuildContext context, String email) async {
    context.loaderOverlay.show();

    final body = {
      "email": email,
      "otp": otpController.text,
    };

    log("------------Function is here");
    try {
      final value = await authRepo.otpVerify(body);
      final verifyOtpModel = VerifyOtpModel.fromJson(value);
      final userData = verifyOtpModel.data;

      log("------------Function is in try block");

      if (verifyOtpModel.status == true && userData != null) {
        log("------------IF CONDITION IS TRUE --- verifyOtpModel.status == true && userData != null");
        // ✅ Success
        log("Otp Verification Success");
        log("User Email: ${userData.email}");
        log("Data: ${verifyOtpModel.data?.toJson()}");

        await prefs.setToken(userData.token!); // Save Token
        await prefs.setUserId(userData.sId!); //  Store User ID

        if (userData.isFormComplete == true) {
          // for navigation false
          await prefs.setIsFirstTimeFalse();
          await prefs.setIsLoggedIn(true);
          context.goNamed(RouteConstants.bottomNavBar);
        } else {
          context.pushNamed(RouteConstants.basicInfoScreen);
        }

        // AuthBottomSheets.showOtpVerificationBottomSheet(context, userData);

        clearControllers();
      } else {
        ("------------Function is in else condition ");
        Fluttertoast.showToast(
          msg: verifyOtpModel.message ?? "Invalid OTP",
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
      log("❌ Exception in signin: $e $stackTrace");
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
