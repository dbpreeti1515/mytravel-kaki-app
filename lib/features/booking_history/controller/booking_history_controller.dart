// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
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
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_screen_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_urls.dart';

class BookingHistoryController extends GetxController {
  // ------------------- Tabs -------------------------
  final historyTabs = ['Booked', 'Completed', 'Canceled'];
  final selectedTab = 0.obs;
  var rating = 0.0.obs;
  RxBool isLoading = false.obs;

  // ✅ Use dynamic so we can store Strings, doubles, ints, etc.
  final bookedList = <Map<String, dynamic>>[].obs;
  final completedList = <Map<String, dynamic>>[].obs;
  final canceledList = <Map<String, dynamic>>[].obs;

  final bookingDetail = Rxn<BookingDetailsData>();
  final RxString selectedTourId = ''.obs;
  final RxString selectedId = ''.obs;
  RxInt? existingRating;
  RxString? existingReview;

  // ------------------- Feedback ---------------------
  RxBool isExpanded = false.obs;
  RxInt selectedRating = 0.obs;
  final feedbackFormKey = GlobalKey<FormState>();
  TextEditingController feedbackController = TextEditingController();
  TextEditingController cancelOrderController = TextEditingController();

  void toggleExpanded() => isExpanded.toggle();

  void toggleExpansion(int index) {
    isExpandedList[index] = !isExpandedList[index];
  }

  // ------------------- Guest Card -------------------
  final RxList<bool> isExpandedList = <bool>[true, false, false].obs;
  // ------------------- Helpers --------------------
  bool isBookingCompleted(String bookingId) {
    return completedList.any((b) => b['id'] == bookingId);
  }

  bool isBookingCanceled(String bookingId) {
    return canceledList.any((b) => b['id'] == bookingId);
  }

  void updateBookingFeedbackInList(
      String orderId, double ratingValue, String review) {
    // Go through all lists
    for (var list in [bookedList, completedList, canceledList]) {
      final index = list.indexWhere((b) => b['id'] == orderId);
      if (index != -1) {
        list[index]['userRatingValue'] = ratingValue;
        list[index]['userReview'] = review;

        // Trigger reactive update
        list[index] = Map<String, dynamic>.from(list[index]);
        break;
      }
    }
  }

  void toggleGuestCardExpansion(int index) {
    isExpandedList[index] = !isExpandedList[index];
  }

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

  // ------------------- API: Active Orders --------------------
  Future<void> fetchActiveOrders(BuildContext context) async {
    try {
      isLoading.value = true;
      final response = await bookingRepo.getActiveOrders();
      final userData = ActiveOrderModel.fromJson(response);

      if (userData.status == true && userData.data != null) {
        final parsedBookings = userData.data!.map((order) {
          return {
            'id': order.sId ?? '',
            'tourId': order.tourId ?? '',
            'imageUrl': order.images ?? AppImages.dummyPlaceOne,
            'category': order.travelCategory ?? 'Unknown',
            'title': order.title ?? 'Untitled',
            'location': '',
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': order.dateRange ?? '',
            'guests':
                '${order.adults ?? 0} Adults${(order.children ?? 0) > 0 ? ' and ${order.children} Child' : ''}',
            'policy': order.freeCancellationMessage ?? '',
            'totalAmount': order.totalAmount?.toStringAsFixed(2) ?? '0.00',
            'freeCancellation': order.freeCancellation,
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
    } catch (e) {
      log("❌ Error fetching bookings: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ------------------- API: Cancelled Orders --------------------
  Future<void> fetchCancelledOrders(BuildContext context) async {
    try {
      isLoading.value = true;
      final response = await bookingRepo.getCancelOrders();
      final cancelOrderModel = CancelOrderModel.fromJson(response);

      if (cancelOrderModel.status == true && cancelOrderModel.data != null) {
        final parsedCancelled = cancelOrderModel.data!.map((order) {
          return {
            'id': order.sId ?? '',
            'tourId': order.tourId ?? '',
            'imageUrl': order.image ?? AppImages.dummyPlaceOne,
            'category': 'Cancelled Trip',
            'title': order.title ?? 'Untitled',
            'location': '',
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': '',
            'guests': '',
            'policy': order.cancelledOn?.isNotEmpty == true
                ? 'Canceled on ${order.cancelledOn}'
                : 'Canceled by user',
            'total': '\$0',
            'canceledOn': order.cancelledOn ?? '',
          };
        }).toList();

        canceledList.assignAll(parsedCancelled);
      } else {
        Fluttertoast.showToast(
          msg:
              cancelOrderModel.message ?? 'Failed to fetch cancelled bookings.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      log("❌ Error fetching cancelled orders: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      // context.loaderOverlay.hide();
      isLoading.value = false;
    }
  }

  // ------------------- API: Completed Orders --------------------
  Future<void> fetchCompletedOrders(BuildContext context) async {
    try {
      isLoading.value = true;
      final response = await bookingRepo.getCompletedOrders();
      final completedOrderModel = CompletedOrderModel.fromJson(response);

      if (completedOrderModel.status == true &&
          completedOrderModel.data != null) {
        final parsedCompleted = completedOrderModel.data!.map((order) {
          return {
            'id': order.sId ?? '',
            'tourId': order.tourId ?? '',
            'imageUrl': order.image ?? AppImages.dummyPlaceOne,
            'category': 'Completed Trip',
            'title': order.title ?? 'Untitled',
            'location': '',
            'duration':
                '${order.totalDurationDays ?? 0} Days and ${order.totalDurationNights ?? 0} Nights',
            'rating': (order.averageRating ?? 0).toStringAsFixed(1),
            'reviews': (order.numberOfUsersRated ?? 0).toString(),
            'date': '',
            'guests': '',
            'userRatingValue': (order.userRating ?? 0).toDouble(), // ✅ numeric
            'total': '\$0',
          };
        }).toList();

        completedList.assignAll(parsedCompleted);
      } else {
        Fluttertoast.showToast(
          msg: completedOrderModel.message ??
              'Failed to fetch completed bookings.',
          backgroundColor: AppColors.redColor,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      log("❌ Error fetching completed orders: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      // context.loaderOverlay.hide();
      isLoading.value = false;
    }
  }

  // ------------------- API: Booking Detail --------------------
  Future<void> fetchBookingDetails(
    BuildContext context,
    String orderId,
    String tourId,
    String? policy,
  ) async {
    if (!context.mounted) return;
    context.loaderOverlay.show();

    try {
      final response = await bookingRepo.getOrderDetail(orderId);
      final bookingData = BookingDetailsModel.fromJson(response);

      if (bookingData.status == true && bookingData.data != null) {
        // ✅ Store booking details
        bookingDetail.value = bookingData.data;

        // ✅ Add the policy from the list item
        bookingDetail.value?.policy = policy;

        selectedTourId.value = tourId;
        selectedId.value = orderId;

        final review = bookingData.data?.userReview;
        if (review != null) {
          existingRating = RxInt(review.rating ?? 0);
          existingReview = RxString(review.review ?? '');
        } else {
          existingRating = null;
          existingReview = null;
        }

        if (context.mounted) context.loaderOverlay.hide();

        if (context.mounted) {
          context.pushNamed(RouteConstants.bookingDetails);
        }
      } else {
        if (context.mounted) context.loaderOverlay.hide();
        Fluttertoast.showToast(
          msg: bookingData.message ?? 'Something went wrong',
        );
      }
    } catch (e) {
      log("❌ Error fetching booking details: $e");
    } finally {
      if (context.mounted) context.loaderOverlay.hide();
    }
  }

  // ------------------- Post Rating & Review --------------------
  Future<void> postRatingAndReview(
      BuildContext context, String tourId, String orderId) async {
    final body = {
      "rating": rating.value.toInt(),
      "review": feedbackController.text.trim(),
      "tourId": tourId,
    };

    try {
      context.loaderOverlay.show();

      final response = await bookingRepo.reviewAndRating(body);
      if (response['status'] == true) {
        // Update the reactive list immediately
        updateBookingFeedbackInList(
            orderId, rating.value, feedbackController.text.trim());

        // Clear inputs
        feedbackController.clear();
        rating.value = 0;
        isExpanded.value = false;

        if (context.mounted) {
          context.loaderOverlay.hide();
          BookingScreenBottomsheet.submitReviewAndRating(context, onTap: () {
            context.pop();
            context.goNamed(RouteConstants.bottomNavBar);
          });
        }
      } else {
        Fluttertoast.showToast(
          msg: response['message'] ?? "Failed to submit review.",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      log("❌ Exception in postRatingAndReview: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // ------------------- Cancel Order --------------------
  Future<void> cancelBookedOrder(BuildContext context, String tourId) async {
    final body = {
      "reason": cancelOrderController.text,
    };

    try {
      context.loaderOverlay.show();

      AppUrls.cancelBookedOrder(tourId);
      final response = await bookingRepo.cancelOrder(body);

      if (response['status'] == true) {
        fetchActiveOrders(context);
        Fluttertoast.showToast(
          msg: response['message'] ?? "Booking cancelled successfully.",
          gravity: ToastGravity.BOTTOM,
          toastLength: Toast.LENGTH_SHORT,
        );
        context.goNamed(RouteConstants.bottomNavBar);
      } else {
        log("❌ Failed to cancel booking: ${response['message']}");
        Fluttertoast.showToast(
          msg: response['message'] ?? "Failed to cancel booking.",
          gravity: ToastGravity.BOTTOM,
          toastLength: Toast.LENGTH_SHORT,
        );
      }
    } catch (e) {
      log("❌ Exception in cancelBookedOrder: $e");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
      cancelOrderController.clear();
    }
  }

  // ------------------- Helpers --------------------
  List<Map<String, dynamic>> get currentList {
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

  // ------------------- Cleanup --------------------
  @override
  void onClose() {
    feedbackController.dispose();
    cancelOrderController.dispose();
    super.onClose();
  }
}
