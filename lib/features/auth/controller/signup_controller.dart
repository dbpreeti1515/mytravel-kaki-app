import 'package:get/get.dart';

class SignupController extends GetxController {
  var email = ''.obs;

  void setEmail(String value) {
    email.value = value;
  }

  // List to store selected preferences
  RxList<String> selectedPreferences = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String preference) {
    if (selectedPreferences.contains(preference)) {
      selectedPreferences.remove(preference); // Deselect if already selected
    } else {
      selectedPreferences.add(preference); // Add to selected preferences
    }
  }

// Additional functions like OTP generation can go here.
}
