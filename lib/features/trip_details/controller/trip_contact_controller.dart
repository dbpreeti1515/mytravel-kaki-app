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
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

import '../../booking_history/models/booking_detail_model.dart';

class TripContactController extends GetxController {
  final tripController = Get.find<TripController>();
  final navController = Get.find<NavigationMenuController>();
  final DashboardRepo dashboardRepo = DashboardRepo();
  final TextEditingController promoCodeController = TextEditingController();
  RxBool isGuestUpdated = false.obs;

  RxBool isLoading = true.obs;
  Rx<GetBookingcart?> bookingCart = Rx<GetBookingcart?>(null);
  // Rx<GetBookingcartData?> promoBookingCart = Rx<GetBookingcartData?>(null);

  // Track current tour ID to detect tour changes
  String _currentTourId = "";

  ///guest add remove
  RxList<Guest> guests = <Guest>[].obs; // Observable list to store guest data

  // Method to add a new guest (with empty values initially)
  void addGuest() {
    guests.add(Guest(name: '', passportNumber: '', age: 0));
  }

  void resetGuests() {
    guests.clear();
    isGuestUpdated.value = false;
  }

  // Method to reset coupon-related data
  void resetCouponData() {
    promoCodeController.clear();
    // Note: We don't reset bookingCart here as it contains tour-specific data
    // The bookingCart will be updated when a new tour is selected
  }

  // Method to check if tour has changed and reset data accordingly
  void checkTourChange(String newTourId) {
    // Check if tour has changed or if booking cart has different tour ID
    final currentCartTourId = tripController.bookingCart.value.tourId ?? "";
    final tourChanged =
        _currentTourId != newTourId && _currentTourId.isNotEmpty;
    final cartTourMismatch =
        currentCartTourId.isNotEmpty && currentCartTourId != newTourId;

    if (tourChanged || cartTourMismatch) {
      // Tour has changed, reset coupon data and guests
      resetCouponData();
      resetGuests();
    }
    _currentTourId = newTourId;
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

  Future<void> addGuestAndUpdateCart(BuildContext context) async {
    try {
      if (!context.mounted) return;

      // Check if tour has changed and reset data if needed
      checkTourChange(tripController.tripId.value);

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

      if (value['status'] == true) {
        if (value['data'] != null) {
          tripController.bookingCart.value =
              GetBookingcartData.fromJson(value['data']);
          tripController.bookingCart.value =
              GetBookingcartData.fromJson(value['data']);

          // Update current tour ID and reset coupon data if tour changed
          checkTourChange(tripController.tripId.value);

          context.pushNamed(RouteConstants.checkOutScreen,
              extra: bookingCart.value);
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
      if (context.mounted) {
        context.loaderOverlay.hide();
      }
    }
  }

// For apply promo code
  Future<void> applyPromoCode(BuildContext context, String cartId) async {
    try {
      if (!context.mounted) return;
      context.loaderOverlay.show();

      final body = {"couponCode": promoCodeController.text.trim()};

      final response = await dashboardRepo.applyPromoCode(
        body,
        id: cartId,
      );

      if (response["status"] == true && response["data"] != null) {
        final updatedCart = GetBookingcartData.fromJson(response["data"]);

        tripController.bookingCart.value = updatedCart;

        Fluttertoast.showToast(
          msg: response["message"] ?? "Coupon applied successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
    } catch (e) {
      log("applyPromoCode error: $e");
    } finally {
      if (context.mounted) {
        context.loaderOverlay.hide();
      }
    }
  }

  // remove promo
  Future<void> removePromoCode(BuildContext context, String cartId) async {
    try {
      isLoading.value = true;
      final response = await dashboardRepo.removePromoCode(id: cartId);
      log("response: $cartId");
      if (response["status"] == true && response["data"] != null) {
        final updatedCart = GetBookingcartData.fromJson(response["data"]);
        tripController.bookingCart.value = updatedCart;
      }
    } catch (e) {
      log("removePromoCode error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // For check out cart
  Future<void> checkOutCart(BuildContext context, String cartId) async {
    try {
      if (!context.mounted) return;
      context.loaderOverlay.show();
      final value = await dashboardRepo.checkOutCart(cartId);
      log("***************** $cartId");
      if (value['status'] == true && value['checkout_url'] != null) {
        log("----------🌟🌟🌟🌟🌟🌟🌟🌟🌟${value['checkout_url']}");
        resetGuests();
        if (context.mounted) {
          context.pushNamed(RouteConstants.paymentWebView,
              extra: value['checkout_url']);
        }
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
      if (context.mounted) {
        context.loaderOverlay.hide();
      }
    }
  }

  @override
  void onClose() {
    // Dispose TextEditingController
    promoCodeController.dispose();

    // Clear reactive values
    guests.clear();
    isGuestUpdated.value = false;
    isLoading.value = false;

    // Reset booking cart values
    tripController.bookingCart.value = GetBookingcartData();
    tripController.bookingCart.refresh();
    bookingCart.value = null;
    bookingCart.refresh();

    super.onClose();
  }
}
