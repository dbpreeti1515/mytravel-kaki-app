import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:my_travel_kaki_app/features/notification/controllers/notification_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/components/popups/warning_popup.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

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
    // controller.fetchNotifications();

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.fetchNotifications();
        }
      },
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(width, height * 0.07),
          child: AppAppBar(
              title: 'Notifications',
              onBack: () async {
                context.pop();
                await controller.fetchNotifications();
              },
              actions: [
                InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) => WarningPopup(
                            title: 'Delete All Notifications',
                            message:
                                'Are you sure you want to delete all notifications?',
                            onConfirm: () async {
                              context.pop();
                              controller.deleteAllNotifications();
                            }));
                  },
                  child: SvgPicture.asset(
                    AppSvgs.deleteIcon,
                    height: height * 0.08,
                    width: width * 0.08,
                    fit: BoxFit.scaleDown,
                    colorFilter:
                        ColorFilter.mode(AppColors.black, BlendMode.srcIn),
                  ),
                ),
              ]),
        ),
        body: Obx(() {
          final list = controller.notificationList;

          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          if (list.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Lottie.asset(
                    AppSvgs.noData,
                    width: width * 0.5,
                  ),
                  AppTextInter(
                      text: "No Notifications Found",
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w400,
                      color: AppColors.shadeBlack),
                ],
              ),
            );
          }
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) =>
                Divider(color: AppColors.grey, height: width * 0.0001),
            itemBuilder: (context, index) {
              final item = list[index];
              return NotificationItem(
                title: item.title ?? 'No Title',
                message: item.message ?? 'No Message',
                time: item.createdAt ?? 'Unknown Time',
                isRead: item.isRead ?? true,
              );
            },
          );
        }),
      ),
    );
  }
}
