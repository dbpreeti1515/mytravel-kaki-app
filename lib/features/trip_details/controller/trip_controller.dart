import 'dart:developer';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';


import '../../../../data/datasources/local/user_prefrence.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_urls.dart';

import '../../home/repo/dashboard_repo.dart';

class TripController extends GetxController {
  var isItinery = false.obs;

  //--------------------------------------dep---------------------------------------
  final DashboardRepo dashboardRepo = DashboardRepo();
  final UserPreferences prefs = UserPreferences();
  Rx<TourDetailModel> tourDetail = Rx<TourDetailModel>(TourDetailModel());

  RxBool isDetailFetched = false.obs;

  RxString  tripId = "".obs;
  RxString  pdfUrl = "".obs;



  // RxBool isPopularTourLoading = false.obs;
  // RxBool isDiscoverTourLoading = false.obs;

  // -- init -- //

  @override
  void onInit() {
    super.onInit();
    getTourDetails();
    // getTourPdf();
  }

  Future<void> getTourDetails() async {
    try {
      isDetailFetched.value = true;
      final token = await prefs.getToken();
      // print("---------------------token $token");

      AppUrls.setTourDetails(tripId.value);

      final value = await dashboardRepo.getTourDetails();
      // print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null) {
          tourDetail.value = TourDetailModel.fromJson(value['data']);
          log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
          log("----------Title : ${tourDetail.value.availableSlot}");
          log("----------${tourDetail.value}");
          log("-------------🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟----------");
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
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
      log("❌ Exception in getPopularTours: $e $stackTrace");
    } finally {
      tourDetail.value.availableSlot = [
        AvailableSlot(
            id: "68762fff8af63fa17703c78e",
            date: "Fri, Aug 1",
            totalSlots: 50,
            price: 1500,
            discountedPrice: 1200,
            reportingTime: "09:00 AM",
            departureTime: "10:00 AM"),
        AvailableSlot(
            id: "68762fff8af63fa17703c78e",
            date: "Fri, Aug 1",
            totalSlots: 50,
            price: 1500,
            discountedPrice: 1200,
            reportingTime: "09:00 AM",
            departureTime: "10:00 AM"),
      ];
      log("-------------����������������������������������----------");
      isDetailFetched.value = false;
    }
  }


  Future<void> getPdfUrl(String ttripId) async {
    try {
      isDetailFetched.value = true;
      final token = await prefs.getToken();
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
