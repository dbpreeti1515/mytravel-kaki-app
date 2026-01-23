import 'dart:developer';

import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';
import '../../../utils/constants/enums.dart';

class DashboardRepo {
  NetworkApiServices services = NetworkApiServices();

  Future<MapSD> getCategory() async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.getCategory, method: HttpMethod.get, useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getPopularTours(List<String?>? catIds,
      {int? page, int? limit}) async {
    try {
      log("________________________ ${catIds?.join(',')}");
      Map<String, String> queryParams = {
        'category': catIds != null ? catIds.join(',') : '',
      };
      if (page != null) queryParams['page'] = page.toString();
      if (limit != null) queryParams['limit'] = limit.toString();

      return await services.sendHttpRequest0(
          url: AppUrls.getPopularTour,
          method: HttpMethod.get,
          queryParams: queryParams,
          useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getTourDiscover({
    required int page,
    required int limit,
  }) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.getTourDiscover,
          method: HttpMethod.get,
          queryParams: {'page': page.toString(), 'limit': limit.toString()},
          useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getTourDetails() async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.getTourDetails, method: HttpMethod.get, useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getTourPdf() async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.getTourPdf, method: HttpMethod.get, useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> addAndUpdateCart(
    MapSD body,
  ) async {
    try {
      return await services.sendHttpRequest0(
        url: AppUrls.addAndUpdateCart,
        method: HttpMethod.post,
        body: body,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> checkOutCart(String? cartId) async {
    try {
      return await services.sendHttpRequest0(
        url: Uri.parse("${AppUrls.checkOutCart}$cartId"),
        method: HttpMethod.post,
        useToken: true,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getCities(String query) async {
    try {
      return await services.sendHttpRequest(
          url: AppUrls.getAllCities,
          method: HttpMethod.get,
          queryParams: {"search": query},
          includeHeaders: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> getTopPicks() async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.topPicks, method: HttpMethod.get, useToken: true);
    } catch (e) {
      rethrow;
    }
  }

  //filterallToure

  Future<MapSD> allFilterToure(Map<String, String> queryParams) async {
    try {
      return await services.sendHttpRequest0(
          url: AppUrls.filterallTour,
          method: HttpMethod.get,
          queryParams: queryParams,
          useToken: true);
    } catch (e) {
      rethrow;
    }
  }

// For apply promo code
  Future<MapSD> applyPromoCode(MapSS body, {required String id}) async {
    try {
      return await services.sendHttpRequest(
        url: Uri.parse("${AppUrls.applyPromoCode}$id"),
        method: HttpMethod.post,
        body: body,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<MapSD> removePromoCode({required String id}) async {
    try {
      return await services.sendHttpRequest(
        url: Uri.parse("${AppUrls.removePromoCode}$id"),
        method: HttpMethod.delete,
        showToastOnError: false, // Don't show toast when no coupon is applied
      );
    } catch (e) {
      rethrow;
    }
  }
}
