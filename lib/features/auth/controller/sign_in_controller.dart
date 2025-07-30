import 'dart:developer';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/routers.dart';

class SignInController extends GetxController {
  //---------------------------------------controller-----------------------------------
  TextEditingController emailController = TextEditingController();

  //---------------------------------------Helper func------------------------------------
  void clearControllers() {
    emailController.clear();
  }

  //--------------------------------------dep---------------------------------------
  final AuthRepo authRepo = AuthRepo();
  final UserPreferences prefs = UserPreferences();

  //---------------------------------------var-----------------------------------------

  // final _user = SignInData.empty().obs;
  // SignInData get user => _user.value;

  //---------------------------------------Api Call-----------------------------------------

  Future<void> signInUser(BuildContext context) async {
    context.loaderOverlay.show();

    final body = {
      "email": emailController.text.trim(),
      "deviceToken": "x",
    };

    try {
      final value = await authRepo.signIn(body);
      final signInModel = SignInModel.fromJson(value);
      final userData = signInModel.data;

      if (signInModel.status == true && userData != null) {
        // ✅ Success
        log("SignIn Success");
        log("User Email: ${userData.email}");
        log("Data: ${signInModel.data?.toJson()}");

        // Navigate
        if (context.mounted) {
          context.push(AppRouter.signInOtpScreen);
        }

        Fluttertoast.showToast(
          msg: signInModel.message ?? "OTP sent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );
        clearControllers();
      } else {
        Fluttertoast.showToast(
          msg: signInModel.message ?? "Sign In failed",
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

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
