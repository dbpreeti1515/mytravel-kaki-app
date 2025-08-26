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
  RxBool isGuestUpdated = false.obs;

  RxBool isLoading = true.obs;
  Rx<GetBookingcart?> bookingCart = Rx<GetBookingcart?>(null);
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

  Future<void> addGuestAndUpdateCart(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      bool isAnyGuestDetailEmpty = false;
      for (final guest in guests) {
        if (guest.name == null ||
            guest.name!.isEmpty ||
            guest.passportNumber == null ||
            guest.passportNumber!.isEmpty ||
            guest.age == null ||
            guest.age == 0) {
          isAnyGuestDetailEmpty = true;
          break;
        }
      }

      if (isAnyGuestDetailEmpty) {
        Fluttertoast.showToast(
          msg: "Please fill all guest details",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
        );
        return;
      }

      final body = {
        "tourId": tripController.tripId.value,
        "availableDateId": tripController.selectedSlotId.value,
        "guests": guests.map((guest) => guest.toJson()).toList(),
      };

      final value = await dashboardRepo.addAndUpdateCart(body);
      print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null) {
          tripController.bookingCart.value =
              GetBookingcartData.fromJson(value['data']);
          tripController.bookingCart.refresh();
          isGuestUpdated.value = true;

          // updatedBookingCart.value = GetBookingcartData.fromJson(value['data']);
          // isGuestUpdated.value = true;
          // updatedBookingCart
          //     .refresh(); // forces refresh if the same instance is reused

          if (tripController.bookingCart.value.title != null) {
            // context.push(AppRoutes.tripContactInfo, extra: bookingCart.value);
            Fluttertoast.showToast(
              msg: "Guest added successfully",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: AppColors.greenColor,
            );
          } else {
            Fluttertoast.showToast(
              msg: "Something went wrong",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: AppColors.redColor,
            );
          }
          // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
          // log("----------bookingCart.value  : ${bookingCart.value.toString() }  ${bookingCart.value.title }");
          // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
        } else {
          // log("----------Popular Tours success, but data is null or not a List");
          Fluttertoast.showToast(
            msg: value['message'] ??
                "Popular Tours success, but data is null or not a List",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to fetch pdf url",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      // ❌ Error
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in getPopularTours: $e $stackTrace");
    } finally {
      print("--------------------------FINALLY RUNNN ");
      context.loaderOverlay.hide();
    }
  }

  Future<void> checkOutCart(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      final body = {
        "paymentStatus": "completed",
        "paymentTransactionId": "CHIP-12345AB678n90XYZ"
      };

      final value = await dashboardRepo.checkOutCart(
          tripController.bookingCart.value.sId, body);

      if (value['status']) {
        print("----------🌟🌟🌟🌟🌟🌟🌟🌟🌟${value['data']}");

        Fluttertoast.showToast(
          msg: "Trip Booked Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.greenColor,
          textColor: AppColors.white,
        );
        resetGuests();
        context.goNamed(RouteConstants.bottomNavBar);
      }
    } catch (e, stackTrace) {
      // ❌ Error
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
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
