import 'package:get/state_manager.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/enums/app_enums.dart';

class PreferenceScreenController extends GetxController {
  RxList<String> selectedPreferences = <String>[].obs;

  // Toggle selection of preferences
  void togglePreference(String preference) {
    if (selectedPreferences.contains(preference)) {
      selectedPreferences.remove(preference); // Deselect if already selected
    } else {
      selectedPreferences.add(preference); // Add to selected preferences
    }
  }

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
      "title": PreferenceEnum.sightseeing.name,
      "id": "6870e30d21132b4d152a9f34",
      "icon": AppSvgs.sightseeing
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
}
