import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/notification/controllers/notification_screen_controller.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../widgets/notification_item.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final NotificationScreenController controller =
        Get.put(NotificationScreenController());

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(width, height * 0.07),
        child: const AppAppBar(title: 'Notifications'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Obx(() {
          final list = controller.notificationList;

          if (list.isEmpty) {
            return const Center(child: Text("No notifications available."));
          }
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = list[index];
              return NotificationItem(
                title: item.title ?? 'No Title',
                message: item.message ?? 'No Message',
                time: item.createdAt ?? 'Unknown Time',
              );
            },
          );
        }),
      ),
    );
  }
}
