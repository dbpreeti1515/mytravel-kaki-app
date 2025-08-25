import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';

import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_urls.dart';

import '../../../utils/components/routes/routes_const.dart';
import '../../home/repo/dashboard_repo.dart';
import '../model/get_booking_cart_model.dart';

class TripController extends GetxController {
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
  late PageController pageController;

  RxBool isDetailFetched = false.obs;
  RxString selectedSlotId = "".obs;

  RxString tripId = "".obs;
  RxString pdfUrl = "".obs;

  // RxBool isPopularTourLoading = false.obs;
  // RxBool isDiscoverTourLoading = false.obs;

  // -- init -- //

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: selectedIndex.value);
    // getTourDetails();
    // getTourPdf();
  }

  @override
  void onClose() {
    pageController.dispose();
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
    pageController.jumpToPage(index);
    selectedIndex.value = index;
    // selectedIndex.value = index;
    // // Animate the page view to the selected tab
    // pageController.animateToPage(
    //   index,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeInOut,
    // );
  }

  Future<void> getTourDetails(BuildContext context) async {
    context.loaderOverlay.show();
    try {
      isDetailFetched.value = true;
      // final token = await prefs.getToken();
      // print("---------------------token $token");

      AppUrls.setTourDetails(tripId.value);

      final value = await dashboardRepo.getTourDetails();

      if (value['status']) {
        if (value['data'] != null) {
          tourDetail.value = TourDetailModel.fromJson(value['data']);
          print('Type of data: ${value['data'].runtimeType}');
          print('Value of data: ${value['data']}');

          // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
          // log("----------${value['data']}");
          // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
        } else {
          // log("----------Popular Tours success, but data is null or not a List");
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to fetch popular tours",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      // ❌ Error
      // Fluttertoast.showToast(
      //   msg: "Something went wrong: $e",
      //   toastLength: Toast.LENGTH_LONG,
      //   gravity: ToastGravity.BOTTOM,
      //   backgroundColor: AppColors.redColor,
      //   textColor: AppColors.white,
      // );
      log("❌ Exception in getTourDetails: $e $stackTrace");
    } finally {
      // log("-------------����������������������������������----------");
      isDetailFetched.value = false;
      context.loaderOverlay.hide();
    }
  }

  Future<void> getPdfUrl(String ttripId) async {
    try {
      isDetailFetched.value = true;
      await prefs.getToken();
      // print("---------------------token $token");

      AppUrls.setTourPdfId(ttripId);

      final value = await dashboardRepo.getTourPdf();
      print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null) {
          pdfUrl.value = value['data'];
          log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
          log("----------Title : ${pdfUrl}");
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
        msg: "Something went wrong: $e",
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

  Future<void> addAndUpdateCart(String ttripId, BuildContext context) async {
    try {
      context.loaderOverlay.show();
      if (selectedSlotId.isEmpty) {
        // print("---------------------selectedSlotId: ${selectedSlotId}");
        Fluttertoast.showToast(
          msg: "Please select a slot",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
        );
        return;
      }

      final body = {
        "tourId": tripId.value,
        "availableDateId": selectedSlotId.value,
        "guests": []
      };

      final value = await dashboardRepo.addAndUpdateCart(body);
      print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null) {
          bookingCart.value = GetBookingcartData.fromJson(value['data']);

          if (bookingCart.value.title != null) {
            context.push(AppRoutes.tripContactInfo, extra: bookingCart.value);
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

  // Future<void> getTourPdf() async {
  //   try {
  //     isDetailFetched.value = true;
  //     final token = await prefs.getToken();
  //     // print("---------------------token $token");
  //
  //     AppUrls.setTourPdf("6891b75bd471d2b83a434006");
  //
  //     final value = await dashboardRepo.getTourPdf();
  //     print("---------------------value: ${value}");
  //
  //     if (value['status']) {
  //       if (value['data'] != null) {
  //         // tourDetail.value = TourDetailModel.fromJson(value['data']);
  //         // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
  //         // log("----------Title : ${tourDetail.value.availableSlot}");
  //         // log("----------${tourDetail.value}");
  //         // log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
  //       } else {
  //         // log("----------Popular Tours success, but data is null or not a List");
  //       }
  //     } else {
  //       Fluttertoast.showToast(
  //         msg: value['message'] ?? "Failed to fetch popular tours",
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //         backgroundColor: AppColors.redColor,
  //         textColor: AppColors.white,
  //       );
  //     }
  //   } catch (e, stackTrace) {
  //     // ❌ Error
  //     Fluttertoast.showToast(
  //       msg: "Something went wrong: $e",
  //       toastLength: Toast.LENGTH_LONG,
  //       gravity: ToastGravity.BOTTOM,
  //       backgroundColor: AppColors.redColor,
  //       textColor: AppColors.white,
  //     );
  //     log("❌ Exception in getPopularTours: $e $stackTrace");
  //   } finally {
  //     tourDetail.value.availableSlot = [
  //       AvailableSlot(
  //           id: "68762fff8af63fa17703c78e",
  //           date: "Fri, Aug 1",
  //           totalSlots: 50,
  //           price: 1500,
  //           discountedPrice: 1200,
  //           reportingTime: "09:00 AM",
  //           departureTime: "10:00 AM"),
  //       AvailableSlot(
  //           id: "68762fff8af63fa17703c78e",
  //           date: "Fri, Aug 1",
  //           totalSlots: 50,
  //           price: 1500,
  //           discountedPrice: 1200,
  //           reportingTime: "09:00 AM",
  //           departureTime: "10:00 AM"),
  //     ];
  //     log("-------------����������������������������������----------");
  //     isDetailFetched.value = false;
  //   }
  // }
}
