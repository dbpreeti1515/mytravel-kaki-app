import 'dart:developer';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/state_manager.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/home/models/dashboard_model.dart';
import 'package:my_travel_kaki_app/features/home/models/discover_tour_model.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import '../../notification/services/notification_services.dart';
import '../repo/dashboard_repo.dart';

class HomeController extends GetxController {
  //--------------------------------------dep---------------------------------------
  final DashboardRepo dashboardRepo = DashboardRepo();
  final UserPreferences prefs = UserPreferences();

  final notificationServices = NotificationService();

  RxList<CategoryNameModel> categoryModel = RxList();
  RxList<PopularTourModel> popularTours = RxList<PopularTourModel>();
  // RxList<DiscoverTourData> discoverTour = RxList<DiscoverTourData>();
  var discoverTour = <DiscoverTourData>[].obs;

  RxBool isCategoryLoading = false.obs;
  RxBool isPopularTourLoading = false.obs;
  RxBool isDiscoverTourLoading = false.obs;

  // -- init -- //
  @override
  void onInit() {
    super.onInit();

    log("[DEBUG] Requesting notification permissions...");
    notificationServices.requestPermission();

    getCategory();
    getPopularTours();
    getToursDiscover();
  }

  // -- get category -- //
  Future<void> getCategory() async {
    isCategoryLoading.value = true;
    try {
      final value = await dashboardRepo.getCategory();

      if (value['status'] == true) {
        if (value['data'] is List) {
          categoryModel.value = (value['data'] as List)
              .map((item) => CategoryNameModel.fromJson(item))
              .toList();

          categoryModel.insert(
            0,
            CategoryNameModel(
              name: "All",
              id: "",
              image: '',
              activate: true,
            ),
          );

          log("----------Category success ------------- ${value['data']}");
        } else {
          Fluttertoast.showToast(msg: "Unexpected category data format");
        }
      } else {
        Fluttertoast.showToast(
          msg: value['message'] ?? "Failed to fetch categories",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      print(stackTrace);
      Fluttertoast.showToast(
        msg: "Something went wrong: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      isCategoryLoading.value = false;
    }
  }

  // -- get popular tours -- //
  Future<void> getPopularTours() async {
    try {
      isPopularTourLoading.value = true;
      List<String?> catIds = [];
      Map<String, dynamic> value = {};

      if (categoryModel.isNotEmpty) {
        catIds = categoryModel
            .where((item) => item.activate == true && item.name != 'All')
            .map((item) => item.id)
            .toList();
        value = await dashboardRepo.getPopularTours(catIds);
      } else {
        value = await dashboardRepo.getPopularTours([]);
      }

      if (value['status'] == true) {
        final data = value['data'];

        if (data is List) {
          popularTours.value =
              data.map((item) => PopularTourModel.fromJson(item)).toList();
        } else if (data is Map<String, dynamic>) {
          popularTours.value = [PopularTourModel.fromJson(data)];
        } else {
          Fluttertoast.showToast(
              msg: "Unexpected data format for popular tours");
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
      print(stackTrace);
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      isPopularTourLoading.value = false;
    }
  }

  // -- get discover tours -- //

  Future<void> getToursDiscover() async {
    try {
      isDiscoverTourLoading.value = true;

      final value = await dashboardRepo.getTourDiscover();
      final data = DiscoverTourModel.fromJson(value);

      if (data.status == true && data.data != null) {
        discoverTour.value = data.data!; // Assign parsed list directly
      } else {
        Fluttertoast.showToast(
          msg: data.message ?? "Failed to fetch discover tours",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: AppColors.redColor,
          textColor: AppColors.white,
        );
      }
    } catch (e, stackTrace) {
      print(stackTrace);
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      isDiscoverTourLoading.value = false;
    }
  }

  // Future<void> getToursDiscover() async {
  //   try {
  //     isDiscoverTourLoading.value = true;
  //     final value = await dashboardRepo.getTourDiscover();

  //     if (value['status'] == true) {
  //       final data = value['data'];

  //       if (data is List) {
  //         discoverTour.value =
  //             data.map((item) => PopularTourModel.fromJson(item)).toList();
  //       } else if (data is Map<String, dynamic>) {
  //         discoverTour.value = [PopularTourModel.fromJson(data)];
  //       } else {
  //         Fluttertoast.showToast(
  //             msg: "Unexpected data format for discover tours");
  //       }
  //     } else {
  //       Fluttertoast.showToast(
  //         msg: value['message'] ?? "Failed to fetch discover tours",
  //         toastLength: Toast.LENGTH_SHORT,
  //         gravity: ToastGravity.BOTTOM,
  //         backgroundColor: AppColors.redColor,
  //         textColor: AppColors.white,
  //       );
  //     }
  //   } catch (e, stackTrace) {
  //     print(stackTrace);
  //     Fluttertoast.showToast(
  //       msg: "Something went wrong: $e ",
  //       toastLength: Toast.LENGTH_LONG,
  //       gravity: ToastGravity.BOTTOM,
  //       backgroundColor: AppColors.redColor,
  //       textColor: AppColors.white,
  //     );
  //   } finally {
  //     isDiscoverTourLoading.value = false;
  //   }
  // }
}
