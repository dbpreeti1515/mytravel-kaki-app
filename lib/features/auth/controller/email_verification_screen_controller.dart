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

class EmailVerificationScreenController extends GetxController {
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
    try {
      final value = await authRepo.otpVerify(body);
      final verifyOtpModel = VerifyOtpModel.fromJson(value);
      final userData = verifyOtpModel.data;
      if (verifyOtpModel.status == true && userData != null) {
        // ✅ Success
        log("Otp Verification Success");
        log("User Email: ${userData.email}");
        log("Data: ${verifyOtpModel.data?.toJson()}");
        await prefs.setToken(userData.token!); // Save Token
        await prefs.setUserId(userData.sId!); //  Store User ID
        await prefs.setIsLoggedIn(true);

        // Navigate
        if (userData.isFormComplete == true) {
          context.goNamed(RouteConstants.bottomNavBar);
        } else {
          context.pushNamed(RouteConstants.basicInfoScreen);
        }

        Fluttertoast.showToast(
          msg: verifyOtpModel.message ?? "OTP verified successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        clearControllers();
      } else {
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
        msg: "Something went wrong: $e",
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
