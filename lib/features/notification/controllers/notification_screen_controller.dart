import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/data/datasources/local/user_prefrence.dart';
import 'package:my_travel_kaki_app/features/notification/models/notification_model.dart';
import 'package:my_travel_kaki_app/features/notification/repositories/notification_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

class NotificationScreenController extends GetxController {
  // ---------------------- Dependencies ---------------------
  final RxList<NotificationData> notificationList = <NotificationData>[].obs;
  final NotificationRepo notificationRepo = NotificationRepo();
  final UserPreferences prefs = UserPreferences();

  @override
  void onReady() {
    super.onReady();
    final ctx = Get.context;
    if (ctx != null) fetchNotifications(ctx);
  }

  Future<void> fetchNotifications(BuildContext context) async {
    context.pushNamed(RouteConstants.notification);
    context.loaderOverlay.show();
    try {
      final response = await notificationRepo.getNotification();
      log(response.toString());
      final model = NotificationModel.fromJson(response);

      if (model.status == true) {
        notificationList.assignAll(model.data!);
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString().replaceAll("Error During Communication", ''.trim()),
        backgroundColor: AppColors.redColor,
        textColor: Colors.white,
      );
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
