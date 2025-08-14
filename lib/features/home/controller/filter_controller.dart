import 'package:get/get.dart';

class FilterTripController extends GetxController {
  var email = ''.obs;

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
