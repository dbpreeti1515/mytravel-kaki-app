import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/constants/routers.dart';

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
    try {
      if (!formKey.currentState!.validate()) {
        hasError.value = true;
        return;
      }
      context.loaderOverlay.show();
      final body = {
        "email": email,
        "otp": otpController.text,
      };
      await authRepo.otpVerify(body).then((value) async {
        if (context.mounted) {
          Fluttertoast.showToast(
            msg: value['message'],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            fontSize: 16.0,
          );
        }
        if (context.mounted) {
          // context.pushNamed(RouteConstants.changePassword, extra: email);
          context.push(AppRouter.bottomNavBar);
        }
      });
      clearControllers();
    } catch (e, stackTrace) {
      if (context.mounted) {
        context.loaderOverlay.hide();
      }
      log(e.toString(), error: e, stackTrace: stackTrace);
    } finally {
      if (context.mounted) {
        context.loaderOverlay.hide();
      }
    }
  }
}
