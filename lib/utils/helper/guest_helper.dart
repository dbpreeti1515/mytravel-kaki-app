import 'package:get/get.dart';
import '../../features/profile/controller/profile_controller.dart';

class GuestHelper {
  static const String guestUserId = "697992fe7cdb4144f570523a";
  static const String guestEmail = "dbpramodtomar@gmail.com";

  static bool isGuest() {
    try {
      final profileController = Get.find<ProfileController>();
      final userData = profileController.userData.value;

      if (userData == null) return false;

      return userData.sId == guestUserId || userData.email == guestEmail;
    } catch (e) {
      return false;
    }
  }
}
