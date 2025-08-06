// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:loader_overlay/loader_overlay.dart';
// import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
// import 'package:my_travel_kaki_app/features/booking_history/repository/booking_repo.dart';

// class BookingDetailsController extends GetxController {
//   RxBool isExpanded = false.obs;
//   var rating = 0.0.obs;
//   TextEditingController feedbackController = TextEditingController();

//   final BookingRepo bookingRepo = BookingRepo();
//   final UserPreferences prefs = UserPreferences();

//   final RxList<bool> isExpandedList = <bool>[true, false, false].obs;
//   final List<TextEditingController> nameControllers =
//       List.generate(3, (_) => TextEditingController(text: "Kevin Khoo"));
//   final List<TextEditingController> passportControllers =
//       List.generate(3, (_) => TextEditingController(text: "J89563356"));
//   final List<TextEditingController> ageControllers =
//       List.generate(3, (_) => TextEditingController(text: "27"));

//   void toggleExpanded() => isExpanded.toggle();

//   void toggleExpansion(int index) {
//     isExpandedList[index] = !isExpandedList[index];
//   }

//   void submitFeedback() {
//     Get.snackbar(
//       "Thank you!",
//       "Your feedback has been submitted.",
//       snackPosition: SnackPosition.BOTTOM,
//     );
//     isExpanded.value = false;
//     feedbackController.clear();
//   }

//   // -------------------- API: Submit Rating and Review --------------------

//   Future<void> postRatingAndReview(BuildContext context, String tourId) async {
//     final body = {
//       "rating": rating.value.toInt(),
//       "review": feedbackController.text.trim(),
//       "tourId": tourId,
//     };

//     try {
//       context.loaderOverlay.show();

//       final response = await bookingRepo.reviewAndRating(body);

//       if (response['status'] == true) {
//         Fluttertoast.showToast(
//           msg: response['message'] ?? "Review submitted successfully.",
//           backgroundColor: Colors.green,
//           textColor: Colors.white,
//         );
//         feedbackController.clear();
//         rating.value = 0;
//       } else {
//         Fluttertoast.showToast(
//           msg: response['message'] ?? "Failed to submit review.",
//           backgroundColor: Colors.red,
//           textColor: Colors.white,
//         );
//       }
//     } catch (e) {
//       print("❌ Exception in postRatingAndReview: $e");
//       Fluttertoast.showToast(
//         msg: "Something went wrong: $e",
//         backgroundColor: Colors.red,
//         textColor: Colors.white,
//       );
//     } finally {
//       context.loaderOverlay.hide();
//     }
//   }
// }
