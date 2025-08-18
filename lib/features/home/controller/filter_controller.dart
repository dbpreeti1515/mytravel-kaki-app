import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/repo/dashboard_repo.dart';
import 'package:my_travel_kaki_app/features/home/models/filter_tour_model.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/enums/app_enums.dart';

class FilterTripController extends GetxController {
  final DashboardRepo repo = DashboardRepo();
  RxList<FilterTourModelDetails> filteredTours = <FilterTourModelDetails>[].obs;

  // List Of Preference data
  List<Map<String, String>> preferences = [
    {
      "title": PreferenceEnum.nature.name,
      "id": "6870e30d21132b4d152a9f31",
      "icon": AppSvgs.nature
    },
    {
      "title": PreferenceEnum.adventure.name,
      "id": "6870e48521132b4d152a9f34",
      "icon": AppSvgs.adventure
    },
    {
      "title": PreferenceEnum.culture.name,
      "id": "6889c163761ac2ba362ae6c2",
      "icon": AppSvgs.culture
    },
    {
      "title": PreferenceEnum.luxury.name,
      "id": "6889c248761ac2ba362ae6c4",
      "icon": AppSvgs.luxury
    },
    {
      "title": PreferenceEnum.religious.name,
      "id": "6889c22c761ac2ba362ae6c3",
      "icon": AppSvgs.religious
    }
  ];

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

// ----------------------------Variables-------------------------------
  var email = ''.obs;
  RxBool isLoading = false.obs;
  final double minRate = 0;
  final double maxRate = 8500;

  // --------------------------TextFields -----------------------------
  final SearchScreenController searchController =
      Get.put(SearchScreenController());
  // Text editing controllers
  final TextEditingController minController = TextEditingController();
  final TextEditingController maxController = TextEditingController();

  final Rx<RangeValues> rangeValues = RangeValues(0, 8500).obs;

  // Future<void> getFilteredTours(Map<String, String> queryParams) async {
  //   try {
  //     isLoading.value = true;
  //     Map<String, String> queryParams = {
  //       "state": searchController.searchController.text,
  //       "date": searchController.selectedDate.value?.toIso8601String() ?? "",
  //     };

  //     final MapSD response = await repo.allFilterToure(queryParams);

  //     if (response['status'] == true && response['data'] != null) {
  //       filteredTours.value = response['data']
  //           .map<FilterTourModelDetails>(
  //               (e) => FilterTourModelDetails.fromJson(e))
  //           .toList();
  //     } else {
  //       filteredTours.clear();
  //     }
  //   } catch (e) {
  //     print("Error fetching tours: $e");
  //     filteredTours.clear();
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> getFilteredTours(Map<String, String> queryParams) async {
    try {
      isLoading.value = true;

      // Build query params dynamically
      final Map<String, String> queryParams = {};

      // Add state if available
      final state = searchController.searchController.text.trim();
      if (state.isNotEmpty) {
        queryParams['state'] = state;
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

      // Add selected preferences (multiple ids as comma separated)
      if (selectedPreferences.isNotEmpty) {
        queryParams['preferences'] = selectedPreferences.join(',');
      }

      // Add selected rating filter
      if (selectedRatePref.isNotEmpty) {
        queryParams['rating'] = selectedRatePref.join(',');
      }

      // Add sorting option (price low/high, most reviewed)
      if (selectedPricesPref.isNotEmpty) {
        queryParams['sort'] =
            selectedPricesPref.first; // assuming one at a time
      }

      // Call repo
      final MapSD response = await repo.allFilterToure(queryParams);

      if (response['status'] == true && response['data'] != null) {
        filteredTours.value = response['data']
            .map<FilterTourModelDetails>(
                (e) => FilterTourModelDetails.fromJson(e))
            .toList();
      } else {
        filteredTours.clear();
      }
    } catch (e) {
      print("Error fetching tours: $e");
      filteredTours.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void setEmail(String value) {
    email.value = value;
  }

  // List to store selected preferences
  // RxList<String> selectedPreferences = <String>[].obs;
  final RxList<String> selectedPreferences = <String>[].obs;
  RxList<String> selectedPricesPref = <String>[].obs;
  RxList<String> selectedRatePref = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String preference) {
    if (selectedPreferences.contains(preference)) {
      selectedPreferences.remove(preference);
    } else {
      selectedPreferences.add(preference);
    }
  }

  // Toggle selection of preferences
  void togglepricesPref(String preference) {
    if (selectedPricesPref.contains(preference)) {
      selectedPricesPref.remove(preference);
    } else {
      selectedPricesPref.add(preference);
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
  }

// Additional functions like OTP generation can go here.
}
