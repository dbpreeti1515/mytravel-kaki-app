import 'dart:convert';
import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class SignInScreenController extends GetxController {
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
          context.pushNamed(RouteConstants.signInOtpScreen,
              extra: emailController.text);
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

  // google sign in

  Future<void> userSignInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return; // User canceled

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        // ✅ Call your API here
        final body = {
          "socialId": user.uid,
          "socialType": "google",
          "email": user.email,
          "name": user.displayName,
          "deviceToken": "some-device-token"
        };

        final res = await http.post(
          Uri.parse("https://kaki-server.onrender.com/user/auth/social-login"),
          headers: {"Content-Type": "application/json"},
          body: json.encode(body),
        );

        if (res.statusCode == 200) {
          log("✅ Login success: ${res.body}");
          // Navigate to next screen
        } else {
          log("❌ Server error: ${res.body}");
        }
      }
    } catch (e, st) {
      log("❌ Google SignIn Exception: $e\n$st");
    }
  }
}
