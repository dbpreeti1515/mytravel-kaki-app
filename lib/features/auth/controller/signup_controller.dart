import 'package:get/get.dart';

class SignupController extends GetxController {
  var email = ''.obs;

  void setEmail(String value) {
    email.value = value;
  }

// Additional functions like OTP generation can go here.
}
