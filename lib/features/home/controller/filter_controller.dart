import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/repo/dashboard_repo.dart';
import 'package:my_travel_kaki_app/features/home/models/filter_tour_model.dart';

class FilterTripController extends GetxController {
  final DashboardRepo repo = DashboardRepo();
  RxList<FilterTourModelDetails> filteredTours = <FilterTourModelDetails>[].obs;

  // List Of Prices Pref
  final pricesPref = [
    {
      "title": "Price (Low to High)",
    },
    {
      "title": "Price (High to Low)",
    },
    {
      "title": "Most Reviewed",
    },
  ];

// List Of Rating Pref
  final ratePref = [
    {
      "title": "1",
    },
    {
      "title": "2",
    },
    {
      "title": "3",
    },
    {
      "title": "4",
    },
    {
      "title": "5",
    },
  ];

// ----------------------------Helper Function------------------------
  void clearFilters() {
    // Clear text fields
    searchController.searchController.clear();
    minController.clear();
    maxController.clear();
    rangeValues.value = RangeValues(0, 8500);
    searchController.selectedDate.value = null;
    selectedPreferences.clear();
    selectedRatePref.clear();
    selectedPricesPref.clear();
    filteredTours.clear();
    // reset pagination
    currentPage.value = 1;
    hasMoreData.value = true;
    isLoadMore.value = false;
  }

// ----------------------------Variables-------------------------------
  var email = ''.obs;
  RxBool isLoading = false.obs;
  final double minRate = 0;
  final double maxRate = 8500;

  // Pagination vars
  RxInt currentPage = 1.obs;
  final int limit = 10;
  RxBool isLoadMore = false.obs;
  RxBool hasMoreData = true.obs;

  ScrollController scrollController = ScrollController();

  // --------------------------TextFields -----------------------------
  final SearchScreenController searchController =
      Get.put(SearchScreenController());
  // Text editing controllers
  final TextEditingController minController = TextEditingController();
  final TextEditingController maxController = TextEditingController();

  final Rx<RangeValues> rangeValues = RangeValues(0, 8500).obs;

  Future<void> loadMoreFilteredTours(Map<String, String> queryParams) async {
    if (isLoading.value || isLoadMore.value || !hasMoreData.value) return;
    isLoadMore.value = true;
    currentPage.value++;
    await getFilteredTours(queryParams, isRefresh: false);
  }

  Future<void> getFilteredTours(Map<String, String> queryParams,
      {bool isRefresh = true}) async {
    try {
      if (isRefresh) {
        isLoading.value = true;
        currentPage.value = 1;
        hasMoreData.value = true;
        filteredTours.clear();
      } else {
        isLoadMore.value = true;
      }

      log("******************** Query Parameters: $queryParams");

      // Add state if available
      final state = searchController.searchController.text.trim();
      if (state.isNotEmpty) {
        queryParams['search'] = state;
      }

      // Add date if available
      final date = searchController.selectedDate.value;
      if (date != null) {
        queryParams['date'] = date.toIso8601String();
      }

      // Add min & max price if valid
      if (minController.text.isNotEmpty) {
        queryParams['minPrice'] = minController.text;
      }
      if (maxController.text.isNotEmpty) {
        queryParams['maxPrice'] = maxController.text;
      }

      // Add selected preferences
      if (selectedPreferences.isNotEmpty) {
        queryParams['category'] = selectedPreferences.join(',');
      }

      // Add selected rating filter
      if (selectedRatePref.isNotEmpty) {
        queryParams['rating'] = selectedRatePref.join(',');
      }

      // Add sorting option
      if (selectedPricesPref.isNotEmpty) {
        final selected = selectedPricesPref.first;
        String sortKey = '';

        if (selected.contains('Low to High')) {
          sortKey = 'priceLowToHigh';
        } else if (selected.contains('High to Low')) {
          sortKey = 'priceHighToLow';
        } else if (selected.contains('Most')) {
          sortKey = 'newEntries';
        }

        queryParams['sortBy'] = sortKey;
      }

      // Pagination
      queryParams['page'] = currentPage.value.toString();
      queryParams['limit'] = limit.toString();

      // Call repo
      final MapSD response = await repo.allFilterToure(queryParams);
      log("*************************** Final Params: $queryParams");

      if (response['status'] == true && response['data'] != null) {
        final newTours = response['data']
            .map<FilterTourModelDetails>(
                (e) => FilterTourModelDetails.fromJson(e))
            .toList();

        if (newTours.isEmpty) {
          hasMoreData.value = false;
        } else {
          filteredTours.addAll(newTours);
          if (newTours.length < limit) {
            hasMoreData.value = false;
          }
        }
      } else {
        if (isRefresh) {
          filteredTours.clear();
        }
        hasMoreData.value = false;
      }
    } catch (e) {
      log("Error fetching tours: $e");
      if (isRefresh) filteredTours.clear();
      hasMoreData.value = false;
    } finally {
      isLoading.value = false;
      isLoadMore.value = false;
    }
  }

  void setEmail(String value) {
    email.value = value;
  }

  RxList<String> selectedPreferences = <String>[].obs;
  RxList<String> selectedPricesPref = <String>[].obs;
  RxList<String> selectedRatePref = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String categoryId) {
    if (selectedPreferences.contains(categoryId)) {
      selectedPreferences.remove(categoryId);
    } else {
      selectedPreferences.add(categoryId);
    }
  }

  // Toggle selection of preferences
  void togglepricesPref(String title) {
    if (selectedPricesPref.contains(title)) {
      // Deselect if tapped again
      selectedPricesPref.remove(title);
    } else {
      // Clear others so only one remains selected
      selectedPricesPref.clear();
      selectedPricesPref.add(title);
    }
  }

  void toggleRatePref(String preference) {
    if (selectedRatePref.contains(preference)) {
      selectedRatePref.remove(preference);
    } else {
      selectedRatePref.add(preference);
    }
  }

  @override
  void onInit() {
    super.onInit();
    minController.text = minRate.toString();
    maxController.text = maxRate.toString();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMoreFilteredTours({});
    }
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

// Additional functions like OTP generation can go here.
}
