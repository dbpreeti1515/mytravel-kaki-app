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

        // Navigate
        if (context.mounted) {
          context.pushNamed(RouteConstants.bottomNavBar);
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

    // try {
    //   if (!formKey.currentState!.validate()) {
    //     hasError.value = true;
    //     return;
    //   }
    //   context.loaderOverlay.show();
    //   await authRepo.otpVerify(body).then((value) async {
    //     if (context.mounted) {
    //       Fluttertoast.showToast(
    //         msg: value['message'],
    //         toastLength: Toast.LENGTH_SHORT,
    //         gravity: ToastGravity.BOTTOM,
    //         fontSize: 16.0,
    //       );
    //     }
    //     if (context.mounted) {
    // context.pushNamed(RouteConstants.bottomNavBar);
    //     }
    //   });
    //   clearControllers();
    // } catch (e, stackTrace) {
    //   if (context.mounted) {
    //     context.loaderOverlay.hide();
    //   }
    //   log(e.toString(), error: e, stackTrace: stackTrace);
    // } finally {
    //   if (context.mounted) {
    //     context.loaderOverlay.hide();
    //   }
    // }
  }
}
