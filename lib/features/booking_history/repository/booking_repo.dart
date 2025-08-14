import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import 'package:my_travel_kaki_app/utils/constants/enums.dart';

class BookingRepo {
  final NetworkApiServices services = NetworkApiServices();

  Future<MapSD> getActiveOrders() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.activeOrders,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

// for getting Cancel orders
  Future<MapSD> getCancelOrders() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.cancelledOrders,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getCompletedOrders() async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.completedOrders,
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getOrderDetail(String orderId) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.setUrls("/user/booking/$orderId"),
        method: HttpMethod.get,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> reviewAndRating(MapSD body) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.ratingAndReview,
          method: HttpMethod.post,
          body: body,
          useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> cancelOrder(MapSS body) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.cancelOrder,
        method: HttpMethod.put,
        useToken: true,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }
}
