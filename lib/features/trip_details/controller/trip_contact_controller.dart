import 'dart:developer';

import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/home/repo/dashboard_repo.dart';
import 'package:my_travel_kaki_app/features/navigation/controller/bottom_nav_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/get_booking_cart_model.dart';
import 'package:my_travel_kaki_app/features/trip_details/repo/booking_cart_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

import '../../booking_history/models/booking_detail_model.dart';

class TripContactController extends GetxController {
  final tripController = Get.find<TripController>();
  final navController = Get.find<NavigationMenuController>();
  final BookingCartRepo bookingCartRepo = BookingCartRepo();
  final DashboardRepo dashboardRepo = DashboardRepo();
  final TextEditingController promoCodeController = TextEditingController();
  RxBool isGuestUpdated = false.obs;

  RxBool isLoading = true.obs;
  Rx<GetBookingcart?> bookingCart = Rx<GetBookingcart?>(null);
  Rx<GetBookingcartData?> promoBookingCart = Rx<GetBookingcartData?>(null);

  RxString cartId = "".obs;
  // Rx<GetBookingcartData> updatedBookingCart =
  //     Rx<GetBookingcartData>(GetBookingcartData());

  ///guest add remove
  RxList<Guest> guests = <Guest>[].obs; // Observable list to store guest data

  // Method to add a new guest (with empty values initially)
  void addGuest() {
    guests.add(Guest(
        name: '', passportNumber: '', age: 0)); // Add guest with empty fields
  }

  void resetGuests() {
    guests.clear(); // removes all old guests
    isGuestUpdated.value = false; // reset flag
  }

  // Method to remove a guest by index
  void removeGuest(int index) {
    guests.removeAt(index);
  }

  // Method to update a guest's details (use it when fields are updated)
  void updateGuest(int index, String name, String password, int age) {
    guests[index].name = name;
    guests[index].passportNumber = password;
    guests[index].age = age;
  }

  Future<void> getTourDetails(String tripId) async {
    try {
      isLoading.value = true;

      log("---------------------.....");
      final response = await bookingCartRepo.getBookingCart(tripId);
      log("---------------------..... value: ${response['status']}   msg : ${response['message']}");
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
        msg: e.toString().replaceAll("Error During Communication", ''),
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

  Future<void> addGuestAndUpdateCart(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      for (final guest in guests) {
        final isNameEmpty = guest.name == null || guest.name!.trim().isEmpty;
        final isPassportEmpty = guest.passportNumber == null ||
            guest.passportNumber!.trim().isEmpty;
        final isAgeEmpty = guest.age == null || guest.age == 0;

        // ✅ Case 1: All fields empty
        if (isNameEmpty && isPassportEmpty && isAgeEmpty) {
          Fluttertoast.showToast(
            msg: "All fields are empty",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
          return;
        }

        // ✅ Case 2: Individual validations
        if (isNameEmpty) {
          Fluttertoast.showToast(
            msg: "Name should not be empty",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
          return;
        }

        if (isPassportEmpty) {
          Fluttertoast.showToast(
            msg: "Passport number should not be empty",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
          return;
        }

        if (isAgeEmpty) {
          Fluttertoast.showToast(
            msg: "Age should not be empty or 0",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
          return;
        }
      }

      // 🔥 Prepare request body
      final body = {
        "tourId": tripController.tripId.value,
        "availableDateId": tripController.selectedSlotId.value,
        "guests": guests.map((guest) => guest.toJson()).toList(),
      };

      // 🚀 Call API
      final value = await dashboardRepo.addAndUpdateCart(body);
      print("--------------------- API Response: ${value['status']}");

      if (value['status'] == true) {
        if (value['data'] != null) {
          tripController.bookingCart.value =
              GetBookingcartData.fromJson(value['data']);
          tripController.bookingCart.refresh();
          cartId.value = tripController.bookingCart.value.sId ?? "";
          context.pushNamed(RouteConstants.checkOutScreen);

          Fluttertoast.showToast(
            msg: "Guest added successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
        } else {
          Fluttertoast.showToast(
            msg: value['message'] ?? "Something went wrong",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to update cart",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      // ❌ Error
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in addGuestAndUpdateCart: $e\n$stackTrace");
    } finally {
      print("-------------------------- FINALLY RUN ------------------");
      context.loaderOverlay.hide();
    }
  }

// For apply promo code
  Future<void> applyPromoCode(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      final body = {"couponCode": promoCodeController.text.trim()};

      final response = await dashboardRepo.applyPromoCode(
        body,
        id: cartId.value,
      );

      if (response["status"] == true && response["data"] != null) {
        final updatedCart = GetBookingcartData.fromJson(response["data"]);

        promoBookingCart.value = updatedCart;

        Fluttertoast.showToast(
          msg: response["message"] ?? "Coupon applied successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      } else {
        Fluttertoast.showToast(
          msg: response["message"] ?? "Failed to apply promo code",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      log("applyPromoCode error: $e");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // remove promo
  Future<void> removePromoCode(BuildContext context) async {
    try {
      context.loaderOverlay.show();
      final response = await dashboardRepo.removePromoCode(id: cartId.value);
      if (response["status"] == true && response["data"] != null) {
        final updatedCart = GetBookingcartData.fromJson(response["data"]);
        promoBookingCart.value = updatedCart;
        // Fluttertoast.showToast(
        //   msg: response["message"] ?? "Promo code removed successfully",
        //   toastLength: Toast.LENGTH_SHORT,
        //   gravity: ToastGravity.BOTTOM,
        //   backgroundColor: AppColors.greenColor,
        //   textColor: AppColors.white,
        // );
      }
    } catch (e) {
      log("removePromoCode error: $e");
    }
  }

  // For check out cart
  Future<void> checkOutCart(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      // final body = {
      //   "paymentStatus": "completed",
      //   "paymentTransactionId": "CHIP-12345AB678n90XYZ"
      // };

      final value = await dashboardRepo
          .checkOutCart(cartId.value);

      if (value['status'] == true && value['checkout_url'] != null) {
        log("----------🌟🌟🌟🌟🌟🌟🌟🌟🌟${value['checkout_url']}");
        // Fluttertoast.showToast(
        //   msg: "Trip Booked Successfully",
        //   toastLength: Toast.LENGTH_SHORT,
        //   gravity: ToastGravity.BOTTOM,
        // );
        
        resetGuests();
        context.pushNamed(RouteConstants.paymentWebView , extra: value['checkout_url']);
      }
    } catch (e, stackTrace) {
      // ❌ Error
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in checkOutCart: $e $stackTrace");
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
