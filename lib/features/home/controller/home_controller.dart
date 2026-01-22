import 'dart:developer';
import 'package:flutter/widgets.dart';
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

  RxBool isCategoryLoading = false.obs;
  RxBool isPopularTourLoading = false.obs;
  RxBool isMorePopularTourLoading = false.obs;
  RxBool isDiscoverTourLoading = false.obs;
  RxBool isMoreDiscoverTourLoading = false.obs;

  final ScrollController discoverScrollController = ScrollController();
  final ScrollController popularScrollController = ScrollController();

  RxList<DiscoverTourData> discoverTour = <DiscoverTourData>[].obs;

  int _page = 1;
  final int _popularLimit = 10;
  int _popularPage = 1;
  final int _limit = 10;
  bool _hasMore = true;
  bool _popularHasMore = true;

  @override
  void onInit() {
    super.onInit();

    log("[DEBUG] Requesting notification permissions...");
    notificationServices.requestPermission();

    getCategory();
    getPopularTours(isInitial: true);
    getToursDiscover(isInitial: true);
    _setupDiscoverPagination();
    _setupPopularPagination();
  }

  void _setupPopularPagination() {
    popularScrollController.addListener(() {
      if (popularScrollController.position.pixels >=
              popularScrollController.position.maxScrollExtent - 200 &&
          !_isPopularLoadingAny() &&
          _popularHasMore) {
        getPopularTours();
      }
    });
  }

  bool _isPopularLoadingAny() =>
      isPopularTourLoading.value || isMorePopularTourLoading.value;

  void _setupDiscoverPagination() {
    discoverScrollController.addListener(() {
      if (discoverScrollController.position.pixels >=
              discoverScrollController.position.maxScrollExtent - 200 &&
          !_isLoadingAny() &&
          _hasMore) {
        getToursDiscover();
      }
    });
  }

  bool _isLoadingAny() =>
      isDiscoverTourLoading.value || isMoreDiscoverTourLoading.value;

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
      log("Get Category Error: ${stackTrace.toString()}");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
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
  Future<void> getPopularTours({bool isInitial = false}) async {
    if (_isPopularLoadingAny()) return;
    try {
      if (isInitial) {
        _popularPage = 1;
        _popularHasMore = true;
        popularTours.clear();
        isPopularTourLoading.value = true;
      } else {
        isMorePopularTourLoading.value = true;
      }

      List<String?> catIds = [];
      Map<String, dynamic> value = {};

      if (categoryModel.isNotEmpty) {
        catIds = categoryModel
            .where((item) => item.activate == true && item.name != 'All')
            .map((item) => item.id)
            .toList();
        value = await dashboardRepo.getPopularTours(catIds,
            page: _popularPage, limit: _popularLimit);
      } else {
        value = await dashboardRepo
            .getPopularTours([], page: _popularPage, limit: _popularLimit);
      }

      if (value['status'] == true) {
        final data = value['data'];

        if (data is List) {
          final List<PopularTourModel> fetchedTours =
              data.map((item) => PopularTourModel.fromJson(item)).toList();

          if (isInitial) {
            popularTours.value = fetchedTours;
          } else {
            popularTours.addAll(fetchedTours);
          }

          if (fetchedTours.length < _popularLimit) {
            _popularHasMore = false;
          } else {
            _popularPage++;
          }
        } else if (data is Map<String, dynamic>) {
          popularTours.value = [PopularTourModel.fromJson(data)];
          _popularHasMore = false;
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
      log("Get Popular Tours Error: ${stackTrace.toString()}");
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", "").trim(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppColors.redColor,
        textColor: AppColors.white,
      );
    } finally {
      isPopularTourLoading.value = false;
      isMorePopularTourLoading.value = false;
    }
  }

  // -- get discover tours -- //
  Future<void> getToursDiscover({bool isInitial = false}) async {
    if (_isLoadingAny()) return;

    try {
      if (isInitial) {
        _page = 1;
        _hasMore = true;
        discoverTour.clear();
        isDiscoverTourLoading.value = true;
      } else {
        isMoreDiscoverTourLoading.value = true;
      }

      final value = await dashboardRepo.getTourDiscover(
        page: _page,
        limit: _limit,
      );

      final data = DiscoverTourModel.fromJson(value);

      if (data.status == true && data.data != null) {
        final existingIds = discoverTour.map((e) => e.id).toSet();

        final newItems =
            data.data!.where((e) => !existingIds.contains(e.id)).toList();

        discoverTour.addAll(newItems);

        /// pagination end check
        if (data.data!.length < _limit) {
          _hasMore = false;
        } else {
          _page++;
        }
      }
    } catch (e, stackTrace) {
      log("Get Tours Discover Error: $stackTrace");
    } finally {
      isDiscoverTourLoading.value = false;
      isMoreDiscoverTourLoading.value = false;
    }
  }
}
