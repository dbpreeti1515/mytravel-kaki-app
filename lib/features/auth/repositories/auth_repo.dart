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

  Future<MapSD> otpVerify(MapSS data) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.verifyOtp,
        method: HttpMethod.post,
        body: data,
        includeHeaders: false,
      );
    } catch (e) {
      rethrow;
    }
  }
}
