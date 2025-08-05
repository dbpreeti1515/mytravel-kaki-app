import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/active_order_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/booking_detail_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/cancel_order_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/completed_order_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/repository/booking_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';

class BookingHistoryController extends GetxController {
  // ------------------- Variables -------------------------
  final historyTabs = ['Booked', 'Completed', 'Canceled'];
  final selectedTab = 0.obs;

  final bookedList = <Map<String, String>>[].obs;
  final completedList = <Map<String, String>>[].obs;
  final canceledList = <Map<String, String>>[].obs;

  // ------------------- Dependencies ---------------------
  final BookingRepo bookingRepo = BookingRepo();
  final UserPreferences prefs = UserPreferences();

  // ------------------- Lifecycle ------------------------

  @override
  void onReady() {
    super.onReady();
    final ctx = Get.context;
    if (ctx != null) {
      fetchActiveOrders(ctx);
    }
  }

  // ------------------- API Functions --------------------
  Future<void> fetchActiveOrders(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      final response = await bookingRepo.getActiveOrders();
      final userData = ActiveOrderModel.fromJson(response);

      if (userData.status == true && userData.data != null) {
        final List<Map<String, String>> parsedBookings =
            userData.data!.map((order) {
          return {
            'imageUrl': order.images ??
                'https://kaki-server.onrender.com/uploads/tour/image1.jpg',
            'category': order.travelCategory ?? 'Unknown',
            'title': order.title ?? 'Untitled',
            'location': '', // Set if available from backend
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': order.dateRange ?? '',
            'guests':
                '${order.adults ?? 0} Adults${(order.children ?? 0) > 0 ? ' and ${order.children} Child' : ''}',
            'policy': order.freeCancellationMessage ?? '',
            'total': '\$0', // You can update this if you have total cost info
          };
        }).toList();

        bookedList.assignAll(parsedBookings);
      } else {
        Fluttertoast.showToast(
          msg: userData.message ?? 'Failed to fetch bookings.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("❌ Error fetching bookings: $e\n$stackTrace");
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // ---------------------- For Cencelled Order-----------------------------
  Future<void> fetchCancelledOrders(BuildContext context) async {
    try {
      context.loaderOverlay.show(); // Show loader

      final response = await bookingRepo.getCancelOrders(); // API call
      print('Responce----------------${response}');
      final cancelOrderModel = CancelOrderModel.fromJson(response);

      if (cancelOrderModel.status == true && cancelOrderModel.data != null) {
        final parsedCancelled = cancelOrderModel.data!.map((order) {
          final hasCancelledOn =
              order.cancelledOn != null && order.cancelledOn!.trim().isNotEmpty;

          return {
            'imageUrl': order.image ?? AppImages.dummyPlaceOne,
            'category': 'Cancelled Trip',
            'title': order.title ?? 'Untitled',
            'location': '',
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': '', // Not provided
            'guests': '', // Not in model
            'policy': hasCancelledOn
                ? 'Canceled on ${order.cancelledOn}'
                : 'Canceled by user',
            'total': '\$0',
            'canceledOn': order.cancelledOn ?? '',
          };
        }).toList();

        canceledList.assignAll(parsedCancelled); // Update the canceled list
        print("✅ Cancelled Orders Fetched: ${canceledList.length}");
      } else {
        Fluttertoast.showToast(
          msg:
              cancelOrderModel.message ?? 'Failed to fetch cancelled bookings.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("❌ Error fetching cancelled orders: $e\n$stackTrace");
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide(); // Hide loader
    }
  }

  // ------------------------Completed Orders-----------------------------

  Future<void> fetchCompletedOrders(BuildContext context) async {
    try {
      context.loaderOverlay.show();

      final response = await bookingRepo.getCompletedOrders();
      final completedOrderModel = CompletedOrderModel.fromJson(response);

      if (completedOrderModel.status == true &&
          completedOrderModel.data != null) {
        final parsedCompleted = completedOrderModel.data!.map((order) {
          return {
            'imageUrl': order.image ?? AppImages.dummyPlaceOne,
            'category': 'Completed Trip',
            'title': order.title ?? 'Untitled',
            'location': '',
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': '', // optional if not available
            'guests': '', // optional
            'policy': 'You rated this trip: ${order.userRating ?? '-'} ★',
            'total': '\$0',
          };
        }).toList();

        completedList.assignAll(parsedCompleted);
        print("✅ Completed Orders Fetched: ${completedList.length}");
      } else {
        Fluttertoast.showToast(
          msg: completedOrderModel.message ??
              'Failed to fetch completed bookings.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e, stackTrace) {
      print("❌ Error fetching completed orders: $e\n$stackTrace");
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

// for getting fetch booking details
  Future<void> fetchBookingDetails(BuildContext context, String orderId) async {
    try {
      final response = await bookingRepo.getOrderDetail(orderId);
      final bookingData = BookingDetailsModel.fromJson(response);

      if (bookingData.status == true) {
        print("✅ Booking Title: ${bookingData.data?.title}");
        // You can store bookingData in an observable or navigate to detail screen

        context.pushNamed(RouteConstants.bookingDetails);
      } else {
        Fluttertoast.showToast(
            msg: bookingData.message ?? 'Something went wrong');
      }
    } catch (e) {
      print("❌ Error fetching booking details: $e");
      Fluttertoast.showToast(msg: "Error: $e");
    }
  }

  // ------------------- Helper Functions -----------------
  List<Map<String, String>> get currentList {
    switch (selectedTab.value) {
      case 1:
        return completedList;
      case 2:
        return canceledList;
      default:
        return bookedList;
    }
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }
}
