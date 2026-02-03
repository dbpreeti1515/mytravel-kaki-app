import 'dart:developer';

import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import '../../../utils/constants/enums.dart';

class AuthRepo {
  NetworkApiServices services = NetworkApiServices();

  // Sign Up
  Future<MapSD> signUp(MapSS body) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.signUp,
          method: HttpMethod.post,
          body: body,
          useToken: false);
    } catch (e) {
      rethrow;
    }
  }

  // Sign In
  Future<MapSD> signIn(MapSS body) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.login,
          method: HttpMethod.post,
          body: body,
          useToken: false);
    } catch (e, stackTrace) {
      log("-------------------------error: $e $stackTrace");
      rethrow;
    }
  }

  // Goole Social sign IN
  Future<MapSD> socialSignIn(MapSS body) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.socialLogin,
          method: HttpMethod.post,
          body: body,
          useToken: false);
    } catch (e) {
      print("-------------------------error: $e");
      rethrow;
    }
  }

// Verify Otp
  Future<MapSD> otpVerify(MapSS body) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.verifyOtp,
        method: HttpMethod.post,
        body: body,
        useToken: false,
      );
    } catch (e) {
      rethrow;
    }
  }

// create profile
  Future<MapSD> createProfile(
    MapSD body,
  ) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.createProfile,
        method: HttpMethod.post,
        body: body,
        useToken: true, // ✅ You're manually passing the token
      );
    } catch (e) {
      rethrow;
    }
  }

  // for get all categories
  Future<MapSD> getAllCategories() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.getAllCategories,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  // for log out
  Future<MapSD> logOut() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.logOut,
        method: HttpMethod.post,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
