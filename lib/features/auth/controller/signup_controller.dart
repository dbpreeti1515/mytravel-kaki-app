// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_up_model.dart';
import 'package:my_travel_kaki_app/features/auth/models/social_login_model.dart';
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

  Future<void> userSignInWithGoogle(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      // Step 1: Google Sign In
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        context.loaderOverlay.hide();
        return; // User cancelled
      }

      final googleAuth = await googleUser.authentication;

      // Step 2: Get Firebase Credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Step 3: Firebase Sign In
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      final user = userCredential.user;

      if (user == null) {
        throw Exception("Firebase authentication failed.");
      }

      // Step 4: Call your backend social login API
      final body = {
        "socialId": user.uid,
        "socialType": "google",
        "email": user.email ?? "",
        "name": user.displayName ?? "",
        "deviceToken": "some-device-token" // Replace with actual device token
      };

      final value = await authRepo.socialSignIn(body);
      final socialLoginModel = SocialLoginModel.fromJson(value);
      final userData = socialLoginModel.data;

      // Step 5: Handle success
      if (socialLoginModel.status == true && userData != null) {
        log("✅ Google Sign In Success");
        log("📧 Email: ${userData.email}");
        log("📦 Data: ${userData.toJson()}");

        Fluttertoast.showToast(
          msg: socialLoginModel.message ?? "Login successful",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );

        // Navigate to bottom nav screen
        if (context.mounted) {
          context.goNamed(RouteConstants.basicInfoScreen);
        }

        clearControllers();
      } else {
        throw Exception(socialLoginModel.message ?? "Google Sign In failed");
      }
    } catch (e, stackTrace) {
      log("❌ Exception during Google Sign In",
          error: e, stackTrace: stackTrace);
      Fluttertoast.showToast(
        msg: "Something went wrong: ${e.toString()}",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  //---------------------------------------dispose-----------------------------------------
  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
