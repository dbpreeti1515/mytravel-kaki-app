import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import 'package:my_travel_kaki_app/utils/constants/enums.dart';

class ProfileRepo {
  NetworkApiServices services = NetworkApiServices();

  // Future<Map<String, dynamic>> userProfile(String? id) async {
  //   try {
  //     return await services.sendHttpRequest(
  //       url: AppUrls.userProfile,
  //       method: HttpMethod.put,
  //       id: id,
  //     );
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<Map<String, dynamic>> updateProfile(String? id) async {
    try {
      return await services.sendHttpRequest(
        url: AppUrls.updateProfile,
        method: HttpMethod.put,
        id: id,
      );
    } catch (e) {
      rethrow;
    }
  }
}
