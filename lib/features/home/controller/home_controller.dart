import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/auth/models/sign_in_model.dart';
import 'package:my_travel_kaki_app/features/auth/models/social_login_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';
import 'package:my_travel_kaki_app/features/home/models/dashboard_model.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

import '../../../utils/constants/app_svgs.dart';
import '../repo/dashboard_repo.dart';

class HomeController extends GetxController {

  //--------------------------------------dep---------------------------------------
  final DashboardRepo dashboardRepo = DashboardRepo();
  final UserPreferences prefs = UserPreferences();
  RxList<CategoryNameModel> categoryModel = RxList();
  RxList<PopularTourModel> popularTours = RxList<PopularTourModel>();
  RxList<PopularTourModel> discoverTour = RxList<PopularTourModel>();

  RxBool isCategoryLoading = false.obs;
  RxBool isPopularTourLoading = false.obs;
  RxBool isDiscoverTourLoading = false.obs;

  // var categories = [
  //   {'icon': AppSvgs.allCategoryIcon, 'label': 'All'},
  //   // {'icon': AppSvgs.luxuryIcon, 'label': 'Luxury'},
  //   // {'icon': AppSvgs.cultureIcon, 'label': 'Culture'},
  //   // {'icon': AppSvgs.adventureIcon, 'label': 'Adventure'},
  //   // {'icon': AppSvgs.natureIcon, 'label': 'Nature'},
  //   // {'icon': AppSvgs.sightseeingIcon, 'label': 'Sightseeing'},
  //   // {'icon': AppSvgs.religiousIcon, 'label': 'Religious'},
  // ];

  // -- init -- //
  @override
  void onInit() {
    super.onInit();
    getCategory();
    getPopularTours(); // Add this line to fetch popular tours when the controller initializes
    getToursDiscover(); // Add this line to fetch popular tours when the controller initializes
  }

    // -- get category -- //
  Future<void> getCategory() async {
    isCategoryLoading.value = true;
    // print("---------------------token ${ await prefs.getToken()}");
    try {
      final value = await dashboardRepo.getCategory();
   //   print("---------------------value: $value['status']");

      // final signInModel = SignInModel.fromJson(value);

      if (value['status']) {

        categoryModel.value = (value['data'] as List)
            .map((item) => CategoryNameModel.fromJson(item))
            .toList();

        categoryModel.value.insert(0, CategoryNameModel(name: "All", id: "", image: AppSvgs.allCategoryIcon, activate: true));
       log("----------Category success ------------- ${value['data']}");

        // categoryModel.value.forEach((item) {
        //   switch (item.name) {
        //     case "Luxury":
        //       categories.add(
        //         {'icon': AppSvgs.luxuryIcon, 'label': 'Luxury'}
        //       );
        //       break;
        //     case "Culture":
        //       categories.add(
        //         {'icon': AppSvgs.cultureIcon, 'label': 'Culture'}
        //       );
        //       break;
        //     case "Adventure":
        //       categories.add(
        //         {'icon': AppSvgs.adventureIcon, 'label': 'Adventure'}
        //       );
        //       break;
        //     case "Nature":
        //       categories.add(
        //         {'icon': AppSvgs.natureIcon, 'label': 'Nature'}
        //       );
        //       break;
        //     case "Sightseeing":
        //       categories.add(
        //         {'icon': AppSvgs.sightseeingIcon, 'label': 'Sightseeing'}
        //       );
        //       break;
        //     case "Religious":
        //       categories.add(
        //         {'icon': AppSvgs.religiousIcon, 'label': 'Religious'}
        //       );
        //       break;
        //   }
        // });

      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Sign In failed",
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
     // log("❌ Exception in signin: $e $stackTrace");
    } finally {
      isCategoryLoading.value = false;
    }
  }

  Future<void> getPopularTours() async {
    try {
      isPopularTourLoading.value = true;
      final token = await prefs.getToken();
      // print("---------------------token $token");
      List<String?> catIds = [];
       var value = <String, dynamic>{} ;
      if(categoryModel.isNotEmpty){
        catIds = categoryModel.where((item) => item.activate == true && item.name != 'All').map((item) => item.id).toList();
         value = await dashboardRepo.getPopularTours(catIds);
      }else{value = await dashboardRepo.getPopularTours([]);}

      // print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null && value['data'] is List) {
          popularTours.value = (value['data'] as List)
              .map((item) => PopularTourModel.fromJson(item))
              .toList();
          // log("----------Popular Tours success. Total tours: ${popularTours.length}");
          // log("----------${popularTours}");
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
     // log("❌ Exception in getPopularTours: $e $stackTrace");
    }
    finally {
      isPopularTourLoading.value = false;
    }
  }

  Future<void> getToursDiscover() async {
    try {
      isDiscoverTourLoading.value = true;
      // print("---------------------token $token");
      final value = await dashboardRepo.getTourDiscover();
     // print("---------------------value: ${value['status']}");

      if (value['status']) {
        if (value['data'] != null && value['data'] is List) {
          discoverTour.value = (value['data'] as List)
              .map((item) => PopularTourModel.fromJson(item))
              .toList();
      //    log("----------Discover Tours success. Total tours: ${discoverTour.length}");
          log("----------${discoverTour}");
      //    log("----------------------------------------");
         log("----------${value['data']}");
        } else {
        //  log("----------Discover Tours success, but data is null or not a List");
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
    //  log("❌ Exception in getPopularTours: $e $stackTrace");
    }finally {
      isDiscoverTourLoading.value = false;
    }
  }

}
