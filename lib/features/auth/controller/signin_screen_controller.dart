import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
import 'package:my_travel_kaki_app/features/auth/models/social_login_model.dart';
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

    final String token = await FirebaseMessaging.instance.getToken() ?? '';

    log("-------------------------Device Token: $token  \n  email ${emailController.text}");
    final body = {
      "email": emailController.text.trim(),
      "deviceToken": token,
    };

    try {
      final value = await authRepo.signIn(body);
      print("value: $value['status']");

      final signInModel = SignInModel.fromJson(value);
      final userData = signInModel.data;

      if (signInModel.status! && userData != null) {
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
      Fluttertoast.showToast(
        msg: "Something went wrong: $e $stackTrace",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      // log("❌ Exception in signin: $e $stackTrace");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // google sign in

  Future<void> userSignInWithGoogle(BuildContext context) async {
    final String token = await FirebaseMessaging.instance.getToken() ?? '';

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
        "deviceToken": token
      };

      final value = await authRepo.socialSignIn(body);
      final socialLoginModel = SocialLoginModel.fromJson(value);
      final userData = socialLoginModel.data;

      // Step 5: Handle success
      if (socialLoginModel.status == true && userData != null) {
        log("✅ Google Sign In Success");
        log("📧 Email: ${userData.email}");
        log("📦 Data: ${userData.toJson()}");
        await prefs.setToken(userData.token!); // Save Token
        await prefs.setUserId(userData.sId!); //  Store User ID
        await prefs.setIsLoggedIn(true);
        print('-----------------------------------------${userData.sId}');
        print(userData.token);

        Fluttertoast.showToast(
          msg: socialLoginModel.message ?? "Login successful",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.green,
          textColor: AppColors.white,
        );

        // Navigate to bottom nav screen
        if (userData.isFormComplete == true) {
          context.goNamed(RouteConstants.bottomNavBar);
        } else {
          context.pushNamed(RouteConstants.basicInfoScreen);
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
}
