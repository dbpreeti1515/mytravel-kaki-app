import 'package:get/get.dart';
import 'package:my_travel_kaki_app/data/datasources/remote/network_api_service.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/repo/dashboard_repo.dart';
import 'package:my_travel_kaki_app/features/home/models/filter_tour_model.dart';

class FilterTripController extends GetxController {
  final DashboardRepo repo = DashboardRepo();
  RxList<FilterTourModelDetails> filteredTours = <FilterTourModelDetails>[].obs;

  var email = ''.obs;
  RxBool isLoading = false.obs;

  final SearchScreenController searchController =
      Get.put(SearchScreenController());

  Future<void> getFilteredTours(Map<String, String> queryParams) async {
    try {
      isLoading.value = true;
      Map<String, String> queryParams = {
        "state": searchController.searchController.text,
        "date": searchController.selectedDate.value?.toIso8601String() ?? "",
      };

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
  RxList<String> selectedPreferences = <String>[].obs;
  RxList<String> selectedPricesPref = <String>[].obs;
  RxList<String> selectedRatePref = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String preference) {
    if (selectedPreferences.contains(preference)) {
      selectedPreferences.remove(preference); // Deselect if already selected
    } else {
      selectedPreferences.add(preference); // Add to selected preferences
    }
  }

  // Toggle selection of preferences
  void togglepricesPref(String preference) {
    if (selectedPricesPref.contains(preference)) {
      selectedPricesPref.remove(preference); // Deselect if already selected
    } else {
      selectedPricesPref.add(preference); // Add to selected preferences
    }
  }

  void toggleRatePref(String preference) {
    if (selectedRatePref.contains(preference)) {
      selectedRatePref.remove(preference); // Deselect if already selected
    } else {
      selectedRatePref.add(preference); // Add to selected preferences
    }
  }

// Additional functions like OTP generation can go here.
}
