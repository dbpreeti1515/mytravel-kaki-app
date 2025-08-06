import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import 'package:my_travel_kaki_app/utils/constants/enums.dart';

class NotificationRepo {
  final NetworkApiServices services = NetworkApiServices();
  Future<MapSD> getNotification() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.notification,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }
}
