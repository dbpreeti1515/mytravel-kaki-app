import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import '../../../utils/constants/enums.dart';

class AuthRepo {
  NetworkApiServices services = NetworkApiServices();

  // Sign Up
  Future<MapSD> signUp(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.signUp,
          method: HttpMethod.post,
          body: body,
          includeHeaders: false);
    } catch (e) {
      rethrow;
    }
  }

  // Sign In
  Future<MapSD> signIn(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.login,
          method: HttpMethod.post,
          body: body,
          includeHeaders: false);
    } catch (e) {
      rethrow;
    }
  }

  // Goole Social sign IN
  Future<MapSD> socialSignIn(MapSS body) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.socialLogin,
          method: HttpMethod.post,
          body: body,
          includeHeaders: false);
    } catch (e) {
      rethrow;
    }
  }

// Verify Otp
  Future<MapSD> otpVerify(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.verifyOtp,
        method: HttpMethod.post,
        body: body,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> createProfile(MapSD body, String token) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.createProfile,
        method: HttpMethod.post,
        body: body,
        headers: {
          "Authorization": "Bearer $token", // ✅ Send as Bearer token
          "Content-Type": "application/json"
        },
        useToken: false, // ✅ You're manually passing the token
      );
    } catch (e) {
      rethrow;
    }
  }
}
