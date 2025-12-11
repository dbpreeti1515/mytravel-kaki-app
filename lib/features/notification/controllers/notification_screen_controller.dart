import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/notification/models/notification_model.dart';
import 'package:my_travel_kaki_app/features/notification/repositories/notification_repo.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class NotificationScreenController extends GetxController {
  // ---------------------- Dependencies ---------------------
  final RxList<NotificationData> notificationList = <NotificationData>[].obs;
  final NotificationRepo notificationRepo = NotificationRepo();
  final UserPreferences prefs = UserPreferences();
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      final response = await notificationRepo.getNotification();
      log("**********************response: ${response.toString()}");
      final model = NotificationModel.fromJson(response);
      if (model.status == true) {
        notificationList.assignAll(model.data!);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> readAllNotifications() async {
    try {
      isLoading.value = true;
      final response = await notificationRepo.readAllNotifications();

      log("!!!!!!!!!!!!!!!!!!!!!!!!${response.toString()}");
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", '').trim(),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAllNotifications() async {
    try {
      isLoading.value = true;
      final response = await notificationRepo.deleteAllNotifications();
      log(response.toString());
      if (response['status'] == true) {
        Fluttertoast.showToast(
          msg: response['message'] ?? 'Notifications deleted successfully',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
        );
      }
      await fetchNotifications();
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", ''.trim()),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
