import 'package:image_picker/image_picker.dart';
import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import 'package:my_travel_kaki_app/utils/constants/enums.dart';

class ProfileRepo {
  NetworkApiServices services = NetworkApiServices();

  Future<MapSD> updateProfile(MapSS body) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.updateProfile,
        method: HttpMethod.put,
        includeHeaders: true,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getUserProfile() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.userProfile,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updateProfilePicture(XFile image) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.updateProfile,
          method: HttpMethod.patch,
          files: {
            "profile": image,
          },
          includeHeaders: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> deleteUserProfile() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.userProfile,
        method: HttpMethod.delete,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getPrivacyPolicy() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.privacyPolicy,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getTermAndCondition() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.termAndCondition,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

 Future<MapSD> getRefundPolicy() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.refundPolicy,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> updatePreferences(MapSD body) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.updateProfile,
          method: HttpMethod.put,
          useToken: true,
          body: body);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> helpAndSupport(
    MapSS body,
  ) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.helpNSupport,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
