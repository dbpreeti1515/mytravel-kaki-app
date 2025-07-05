import 'package:get/get.dart';
import 'package:flutter/material.dart';

class BookingDetilsController extends GetxController {


    RxBool isExpanded = false.obs;
  RxInt selectedRating = 0.obs;
  TextEditingController feedbackController = TextEditingController();

  void toggleExpanded() => isExpanded.toggle();

  void selectRating(int rating) => selectedRating.value = rating;

  void submitFeedback() {
    Get.snackbar(
      "Thank you!",
      "Your feedback has been submitted.",
      snackPosition: SnackPosition.BOTTOM,
    );
    // Here you can call API to submit feedback data
    isExpanded.value = false;
    selectedRating.value = 0;
    feedbackController.clear();
  }




  final RxList<bool> isExpandedList = <bool>[true, false, false].obs;

  final List<TextEditingController> nameControllers =
      List.generate(3, (_) => TextEditingController(text: "Kevin Khoo"));
  final List<TextEditingController> passportControllers =
      List.generate(3, (_) => TextEditingController(text: "J89563356"));
  final List<TextEditingController> ageControllers =
      List.generate(3, (_) => TextEditingController(text: "27"));

  void toggleExpansion(int index) {
    isExpandedList[index] = !isExpandedList[index];
  }
}
