import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchScreenController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  final List<String> destinations = [
    "Paris",
    "Eiffel Tower",
    "Paris, Ontario",
    "Madagascar",
    "India",
    "China",
    "Australia",
    "Norway",
  ];

  RxList<String> filteredDestinations = <String>[].obs;
  RxBool isSearchActive = false.obs;

  @override
  void onInit() {
    super.onInit();
    filteredDestinations.assignAll(destinations);
    searchFocusNode.addListener(() {
      isSearchActive.value = searchFocusNode.hasFocus;
    });
  }

  void filterDestinations(String query) {
    if (query.isEmpty) {
      filteredDestinations.assignAll(destinations);
    } else {
      filteredDestinations.assignAll(
        destinations
            .where((d) => d.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }

  void clearSearch() {
    searchController.clear();
    filteredDestinations.assignAll(destinations);
    isSearchActive.value = false;
    searchFocusNode.unfocus();
  }

  @override
  void onClose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.onClose();
  }
}
