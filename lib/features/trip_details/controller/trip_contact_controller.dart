import 'dart:developer';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/get_booking_cart_model.dart';
import 'package:my_travel_kaki_app/features/trip_details/repo/booking_cart_repo.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class TripContactController extends GetxController {
  final BookingCartRepo bookingCartRepo = BookingCartRepo();
  RxBool isDetailFetched = false.obs;

  RxBool isLoading = true.obs;
  Rx<GetBookingcart?> bookingCart = Rx<GetBookingcart?>(null);

  Future<void> getTourDetails(String tripId) async {
    try {
      isLoading.value = true;

      final response = await bookingCartRepo.getBookingCart(tripId);
      // print("---------------------value: ${value['status']}");

      if (response['status']) {
        if (response['data'] != null) {
          bookingCart.value = GetBookingcart.fromJson(response['data']);
          log("----------Popular Tours 💥💥💥💥💥success");
        } else {
          log("----------Popular Tours 💥💥💥💥💥success, but data is null or not a List");
        }
      } else {
        Fluttertoast.showToast(
          msg: response['message'] ?? "Failed to fetch popular tours",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      // Error
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log(" Exception in getPopularTours: $e $stackTrace");
    } finally {
      isLoading.value = false;
    }
  }
}
