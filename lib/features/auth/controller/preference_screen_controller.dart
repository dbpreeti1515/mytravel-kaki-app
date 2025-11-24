import 'dart:developer';

import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/models/all_category_model.dart';
import 'package:my_travel_kaki_app/features/auth/repositories/auth_repo.dart';

class PreferenceScreenController extends GetxController {
  /// List of preference maps: {id, title, icon}
  final RxList<Map<String, String>> preferences = <Map<String, String>>[].obs;

  /// Stores selected category IDs
  final RxList<String> selectedPreferences = <String>[].obs;

  /// Repository instance
  final AuthRepo authRepo = AuthRepo();

  /// Toggle preference selection by title
  void togglePreference(String title) {
    final preference = preferences.firstWhereOrNull((e) => e['title'] == title);
    if (preference == null) return;

    final id = preference['id'];
    if (id == null) return;

    if (selectedPreferences.contains(id)) {
      selectedPreferences.remove(id);
    } else {
      selectedPreferences.add(id);
    }
  }

  /// Check if a preference is selected
  bool isSelected(String title) {
    final preference = preferences.firstWhereOrNull((e) => e['title'] == title);
    if (preference == null) return false;
    final id = preference['id'];
    if (id == null) return false;
    return selectedPreferences.contains(id);
  }

  @override
  void onInit() {
    super.onInit();
    getAllCategories();
  }

  /// Fetch all categories from API
  Future<void> getAllCategories() async {
    try {
      final response = await authRepo.getAllCategories();
      final model = AllCategoryModel.fromJson(response);

      if (model.status == true &&
          model.data != null &&
          model.data!.isNotEmpty) {
        preferences.value = model.data!
            .map((e) => {
                  'id': e.sId ?? '',
                  'title': e.name ?? 'Untitled',
                  'icon': e.image ?? '', // handle null image safely
                })
            .toList();
      } else {
        preferences.clear();
      }
    } catch (e) {
      log("❌ Error fetching categories: $e");
      preferences.clear();
    }
  }
}
