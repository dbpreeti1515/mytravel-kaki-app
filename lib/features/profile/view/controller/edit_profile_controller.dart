import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class EditProfileController {
  RxBool isLoading = false.obs;
  final TextEditingController nameController =
  TextEditingController(text: 'Kevin Kho');
  final TextEditingController emailController =
  TextEditingController(text: 'kevin_khoo@gmail.com');
  final TextEditingController addressController = TextEditingController(
    text:
    '123 Jalan Bukit Bintang, Kuala Lumpur, Wilayah Persekutuan, Malaysia',
  );
  final TextEditingController passportController =
  TextEditingController(text: 'A1234567');

}