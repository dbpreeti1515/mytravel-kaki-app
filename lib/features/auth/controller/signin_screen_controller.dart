// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
import 'package:my_travel_kaki_app/features/auth/models/social_login_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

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

  Future<void> signInUser(BuildContext context,
      {bool shouldNavigate = true, required String email}) async {
    context.loaderOverlay.show();

    final String token = await FirebaseMessaging.instance.getToken() ?? '';

    log("-------------------------Device Token: $token  \n  email ${emailController.text}");
    final body = {
      "email": email,
      "deviceToken": token,
    };

    try {
      log("-------------------------Function is here--- try");
      final value = await authRepo.signIn(body);
      log("value: $value['status']");

      final signInModel = SignInModel.fromJson(value);
      final userData = signInModel.data;

      log("-------------------------status: ${signInModel.status}");

      if (signInModel.status == true && userData != null) {
        log(" condition is true  ${signInModel.status}");
        // ✅ Success
        log("SignIn Success");
        log("User Email: ${userData.email}");
        log("Data: ${signInModel.data?.toJson()}");

        // Navigate conditionally
        if (shouldNavigate && context.mounted) {
          context.pushNamed(RouteConstants.signInOtpScreen,
              extra: emailController.text);
        }

        Fluttertoast.showToast(
          msg: signInModel.message ?? "OTP sent to your email",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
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

  // social Login
  Future<void> socialLogin(BuildContext context,
      {required String socialId,
      required String socialType,
      required String email,
      required String name,
      required String deviceToken}) async {
    // Step 4: Call your backend social login API
    final body = {
      "socialId": socialId,
      "socialType": socialType,
      "email": email,
      "name": name,
      "deviceToken": deviceToken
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
      // await prefs.setIsLoggedIn(true);
      await prefs.setIsFirstTimeFalse();
      log('-----------------------------------------${userData.sId}');
      log(userData.token.toString());

      Fluttertoast.showToast(
        msg: socialLoginModel.message ?? "Login successful",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );

      // Navigate to bottom nav screen
      if (userData.isFormComplete == true) {
        await prefs.setIsLoggedIn(true);
        context.goNamed(RouteConstants.bottomNavBar);
      } else {
        context.pushNamed(RouteConstants.basicInfoScreen);
      }

      clearControllers();
    } else {
      throw Exception(socialLoginModel.message ?? "Google Sign In failed");
    }
  }

  // google sign in

  Future<void> userSignInWithGoogle(BuildContext context) async {
    final String token = await FirebaseMessaging.instance.getToken() ?? '';

    try {
      context.loaderOverlay.show();
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();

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

      // call social login api
      await socialLogin(context,
          socialId: user.uid,
          socialType: "google",
          email: user.email ?? "",
          name: user.displayName ?? "",
          deviceToken: token);
    } catch (e, stackTrace) {
      log("❌ Exception during Google Sign In",
          error: e, stackTrace: stackTrace);
      print("-------------------------error: $e");
      print("-------------------------stackTrace: $stackTrace");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  /// Sign in with Apple
  Future<void> signInWithApple(BuildContext context) async {
    final String token = await FirebaseMessaging.instance.getToken() ?? '';
    try {
      context.loaderOverlay.show();
      // Request credential from Apple
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      // Get the identity token and authorization code
      final String? identityToken = credential.identityToken;
      final String? authorizationCode = credential.authorizationCode;
      final String? userIdentifier = credential.userIdentifier;

      if (identityToken == null ||
          authorizationCode == null ||
          userIdentifier == null) {
        throw Exception('Failed to get Apple authentication tokens');
      }

      // Get user information
      final String? email = credential.email;

      // Build fullName - handle cases where only one name is provided
      String? fullName;
      if (credential.givenName != null && credential.familyName != null) {
        fullName = '${credential.givenName} ${credential.familyName}';
      } else if (credential.givenName != null) {
        fullName = credential.givenName;
      } else if (credential.familyName != null) {
        fullName = credential.familyName;
      }

      log('🍎 Apple Auth - Email: $email, FullName: $fullName');
      log(
        '🍎 Apple Auth - GivenName: ${credential.givenName}, FamilyName: ${credential.familyName}',
      );

// call social login api
      await socialLogin(context,
          socialId: userIdentifier,
          socialType: "apple",
          email: email ?? "",
          name: fullName ?? "",
          deviceToken: token);
      context.loaderOverlay.hide();
    } on SignInWithAppleAuthorizationException catch (e) {
      // User cancel or auth failure — return null to let caller decide UX.
      debugPrint(
        '❌ Apple auth exception: code=${e.code}, message=${e.message}',
      );
      log('❌ Apple auth exception: code=${e.code}, message=${e.message}');
      return null;
    } on PlatformException catch (e) {
      debugPrint('❌ Apple platform exception: ${e.message}');
      log('❌ Apple platform exception: ${e.message}');
      return null;
    } catch (e, stackTrace) {
      debugPrint('❌ Error signing in with Apple: $e');
      log('❌ Error signing in with Apple: $e');
      log('❌ Stack trace: $stackTrace');
      return null;
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
