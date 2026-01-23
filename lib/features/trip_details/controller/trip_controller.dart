// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_urls.dart';
import '../../../utils/components/routes/routes_const.dart';
import '../../home/repo/dashboard_repo.dart';
import '../model/get_booking_cart_model.dart';

class TripController extends GetxController {
  Map<String, String> meals = {
    'Lunch': AppSvgs.lunchIcon,
    'Dinner': AppSvgs.dinnerIcon,
    'Breakfast': AppSvgs.breakfastIcon,
  };

  var isItinery = false.obs;

  //--------------------------------------dep---------------------------------------
  final DashboardRepo dashboardRepo = DashboardRepo();
  final UserPreferences prefs = UserPreferences();
  Rx<TourDetailModel> tourDetail = Rx<TourDetailModel>(TourDetailModel());
  Rx<GetBookingcartData> bookingCart =
      Rx<GetBookingcartData>(GetBookingcartData());

  final PageController imageViewController = PageController();
  RxInt currentPage = 0.obs;
  RxInt selectedIndex = 0.obs;

  RxBool isDetailFetched = false.obs;
  RxString selectedSlotId = "".obs;

  RxString tripId = "".obs;
  RxString pdfUrl = "".obs;

  // Track current tour ID to detect changes
  String? _currentTourId;

  // RxBool isPopularTourLoading = false.obs;
  // RxBool isDiscoverTourLoading = false.obs;

  // -- init -- //

  @override
  void onClose() {
    imageViewController.dispose();
    super.dispose();
  }

  @override
  void onReady() {
    super.onReady();
    selectedSlotId.value = "";
  }

  @override
  void dispose() {
    super.dispose();
    selectedSlotId.value = "";
  }

  void onTabTapped(int index) {
    selectedIndex.value = index;
  }

  // Method to reset all tour-related data
  void resetTourData() {
    selectedSlotId.value = "";
    bookingCart.value = GetBookingcartData();
    tourDetail.value = TourDetailModel();
    currentPage.value = 0;
    selectedIndex.value = 0;
    isDetailFetched.value = false;
    _currentTourId = null;
  }

  // Method to clear data when user navigates away
  void clearTourData() {
    resetTourData();
    if (imageViewController.hasClients) {
      imageViewController.jumpToPage(0);
    }
  }

  // Method to check if tour has changed and reset data accordingly
  void checkAndResetForNewTour(String newTripId) {
    if (_currentTourId != null && _currentTourId != newTripId) {
      log("🔄 Tour changed from $_currentTourId to $newTripId - resetting data");
      resetTourData();
    }
    _currentTourId = newTripId;
  }

// For get tour details
  Future<void> getTourDetails() async {
    try {
      isDetailFetched.value = true;

      // ✅ Check if this is a new tour and reset data accordingly
      checkAndResetForNewTour(tripId.value);

      AppUrls.setTourDetails(tripId.value);

      final value = await dashboardRepo.getTourDetails();

      if (value['status']) {
        if (value['data'] != null) {
          tourDetail.value = TourDetailModel.fromJson(value['data']);
          log("✅ Tour details loaded successfully for trip ID: ${tripId.value}");
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to fetch tour details",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      log("❌ Exception in getTourDetails: $e $stackTrace");
    } finally {
      isDetailFetched.value = false;
    }
  }

// For get pdf url
  Future<void> getPdfUrl(String ttripId) async {
    try {
      isDetailFetched.value = true;
      await prefs.getToken();
      // print("---------------------token $token");

      AppUrls.setTourPdfId(ttripId);

      final value = await dashboardRepo.getTourPdf();

      if (value['status']) {
        if (value['data'] != null) {
          pdfUrl.value = value['data'];
          log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
          log("----------Title : $pdfUrl");
          log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
        } else {
          // log("----------Popular Tours success, but data is null or not a List");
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
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in getPopularTours: $e $stackTrace");
    } finally {
      isDetailFetched.value = false;
    }
  }

// For add and update cart
  Future<void> addAndUpdateCart(String ttripId, BuildContext context) async {
    try {
      context.loaderOverlay.show();
      if (selectedSlotId.isEmpty) {
        Fluttertoast.showToast(
          msg: "Please select a slot",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
        );
        return;
      }

      // Check for slot availability
      final selectedSlot = tourDetail.value.availableSlot?.firstWhereOrNull(
        (slot) => slot.id == selectedSlotId.value,
      );

      if (selectedSlot != null) {
        int availableSlots = (selectedSlot.totalSlots ?? 0);
        if (availableSlots <= 0) {
          Fluttertoast.showToast(
            msg: "Not enough slots available",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
          return;
        }
      }

      final body = {
        "tourId": tripId.value,
        "availableDateId": selectedSlotId.value,
        "guests": []
      };

      final value = await dashboardRepo.addAndUpdateCart(body);

      if (value['status']) {
        if (value['data'] != null) {
          bookingCart.value = GetBookingcartData.fromJson(value['data']);

          if (bookingCart.value.title != null) {
            log("✅ Booking cart created successfully - navigating to contact info");
            context.push(AppRoutes.tripContactInfo, extra: bookingCart.value);
          }
        } else {
          Fluttertoast.showToast(
            msg: value['message'] ?? "Booking failed - data is null",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: AppColors.redColor,
            textColor: AppColors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to add to cart",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in addAndUpdateCart: $e $stackTrace");
    } finally {
      context.loaderOverlay.hide();
    }
  }

  // Method to handle booking completion cleanup
  void onBookingCompleted() {
    log("🎉 Booking completed - clearing tour data");
    clearTourData();
  }

  // Method to handle booking cancellation cleanup
  void onBookingCancelled() {
    log("❌ Booking cancelled - clearing tour data");
    clearTourData();
  }
}
