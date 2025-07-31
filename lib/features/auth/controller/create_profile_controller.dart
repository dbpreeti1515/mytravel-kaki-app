import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class CreateProfileController extends GetxController {
  // ----------------------Controllers----------------------
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController passportController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  // -------------------------Variables----------------------
  final List<String> genders = ['Male', 'Female', 'Other'];
  final List<String> nationality = [
    'America',
    'Malesia',
    'Alaska',
  ];
}
