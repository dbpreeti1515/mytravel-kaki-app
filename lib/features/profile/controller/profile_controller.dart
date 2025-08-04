import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  RxBool isProfileUpdate = false.obs;
  RxBool isLoading = false.obs;

  RxBool isInitilized = false.obs;
  RxBool onInitRun = false.obs;

  var pickedImage = Rxn<File>();
  Future<void> pickImage(ImageSource imageSource) async {
    final picked = await ImagePicker().pickImage(source: imageSource);
    if (picked != null) {
      pickedImage.value = File(picked.path);
    }
  }

  @override
  Future<void> onInit() async {
    // CurrentUserController currentUserController = Get.put(CurrentUserController());
    if (onInitRun.value) {
      return;
    }
    try {
      isInitilized.value = false;
      print("-----------------------------profile screen controller 1");
      // await currentUserController.fetchUserDataUid(context);
    } catch (e, s) {
      print("-----------------------------profile screen controller $s");
    } finally {
      isInitilized.value = true;
      pickedImage.value = null;
      print("-----------------------------profile screen controller 2");
      super.onInit();
    }
  }

  @override
  void onClose() {
    pickedImage.value = null;
    super.onClose();
  }
}
