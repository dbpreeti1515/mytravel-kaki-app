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

  @override
  void onInit() {
    fetchTopPicks();
    super.onInit();

    searchController.clear();
    filteredDestinations.clear();

    searchFocusNode.addListener(() {
      isSearchActive.value = searchFocusNode.hasFocus;
      if (searchFocusNode.hasFocus) {
        getSearchCities();
      }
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
      if (destinations.isEmpty) {
        Get.context?.loaderOverlay.show();
      }

      final response = await dashboardRepo.getCities(searchController.text);
      final value = GetAllCitiesModel.fromJson(response);

      final List<String> cityNames = value.data
              ?.map((city) => city.name ?? '')
              .where((name) => name.isNotEmpty)
              .toList() ??
          [];

      if (cityNames.isEmpty && searchController.text.isNotEmpty) {
        filteredDestinations.assignAll(destinations);
      } else {
        destinations.assignAll(cityNames);
        filteredDestinations.assignAll(cityNames);
      }
    } catch (e) {
      print("Error fetching cities: $e");
    } finally {
      Get.context?.loaderOverlay.hide();
    }
  }

  // for showing top Picks

  Future<void> fetchTopPicks() async {
    try {
      isLoadingTopPicks.value = true;
      final response = await dashboardRepo.getTopPicks();
      final data = TopPicksModel.fromJson(response);

      if (data.status == true && data.data != null) {
        topPicks.assignAll(data.data!);
      }
    } catch (e) {
      print("Error fetching top picks: $e");
    } finally {
      isLoadingTopPicks.value = false;
    }
  }

  /// Clear search manually (e.g., clear button)
  void clearSearch() {
    searchController.clear();
    filteredDestinations.assignAll(destinations);
    isSearchActive.value = false;
    searchFocusNode.unfocus();
  }

  @override
  void onClose() {
    // ❌ Do NOT clear here — keeps selected city when navigating back
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }
}
