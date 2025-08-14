import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/home/models/get_all_cities.dart';
import 'package:my_travel_kaki_app/features/home/models/top_picks_model.dart';
import 'package:my_travel_kaki_app/features/home/repo/dashboard_repo.dart';

class SearchScreenController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  RxList<String> destinations = <String>[].obs;
  RxList<String> filteredDestinations = <String>[].obs;
  RxBool isSearchActive = false.obs;
  RxList<TopPicksData> topPicks = <TopPicksData>[].obs;
  RxBool isLoadingTopPicks = false.obs;
  final DashboardRepo dashboardRepo = DashboardRepo();
  var hideIntroAndTopPicks = false.obs;

  final showCalendar = false.obs;
  final selectedDate = Rxn<DateTime>();
  final showTopPicks = true.obs; // default: show images

  @override
  void onInit() {
    super.onInit();
    fetchTopPicks();

    searchFocusNode.addListener(() {
      isSearchActive.value = searchFocusNode.hasFocus;
      if (searchFocusNode.hasFocus) getSearchCities();
    });

    searchController.addListener(() {
      filterDestinations(searchController.text);
    });
  }

  void filterDestinations(String query) {
    if (query.isEmpty) {
      filteredDestinations.assignAll(destinations);
    } else {
      getSearchCities();
    }
  }

  Future<void> getSearchCities() async {
    try {
      if (destinations.isEmpty) Get.context?.loaderOverlay.show();

      final response = await dashboardRepo.getCities(searchController.text);
      final data = GetAllCitiesModel.fromJson(response);

      final cityNames = data.data
              ?.map((city) => city.name ?? '')
              .where((name) => name.isNotEmpty)
              .toList() ??
          [];

      destinations.assignAll(cityNames);
      filteredDestinations.assignAll(cityNames);
    } catch (e) {
      debugPrint("Error fetching cities: $e");
    } finally {
      Get.context?.loaderOverlay.hide();
    }
  }

  Future<void> fetchTopPicks() async {
    try {
      isLoadingTopPicks.value = true;
      final response = await dashboardRepo.getTopPicks();
      final data = TopPicksModel.fromJson(response);

      if (data.status == true && data.data != null) {
        topPicks.assignAll(data.data!);
      }
    } catch (e) {
      debugPrint("Error fetching top picks: $e");
    } finally {
      isLoadingTopPicks.value = false;
    }
  }

  void clearSearch() {
    searchController.clear();
    filteredDestinations.assignAll(destinations);
    isSearchActive.value = false;
    searchFocusNode.unfocus();
  }

  void loadExperiencesForDate(DateTime date) {
    debugPrint("Loading experiences for $date");
    showTopPicks.value = false; // hide top picks after date selection
  }

  @override
  void onClose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }
}
