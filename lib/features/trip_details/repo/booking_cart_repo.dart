import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';

import '../../../utils/constants/enums.dart';

class BookingCartRepo {
  NetworkApiServices services = NetworkApiServices();

  // Sign Up
  Future<MapSD> getBookingCart(String tripId) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.getBookingCart,
          method: HttpMethod.get,
          useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

}

