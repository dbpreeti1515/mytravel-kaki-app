import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';

class EditProfileController {
  RxBool isLoading = false.obs;

  final List<String> nationality = [
    'America',
    'Malesia',
    'Alaska',
  ];

  // ----------------------Controllers---------------------

  final DropdownController nationallityController = DropdownController();
  final TextEditingController nameController =
      TextEditingController(text: 'Prashant Kho');
  final TextEditingController emailController =
      TextEditingController(text: 'kevin_khoo@gmail.com');
  final TextEditingController addressController = TextEditingController(
    text:
        '123 Jalan Bukit Bintang, Kuala Lumpur, Wilayah Persekutuan, Malaysia',
  );
  final TextEditingController passportController =
      TextEditingController(text: 'A1234567');

// --------------------------------API Calling --------------------------------
  Future<void> updateProfile(BuildContext context, String email) async {
    context.loaderOverlay.show();
  }
}
