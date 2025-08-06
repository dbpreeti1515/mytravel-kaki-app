import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_card.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_text.dart';

class BookingHistoryScreen extends StatelessWidget {
  BookingHistoryScreen({super.key});
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // Trigger API after widget builds (safe context usage)
    Future.microtask(() {
      controller.fetchActiveOrders(context);
    });

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: AppTextPoppins(
            text: AppText.bookingHistory,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BookingTabItem(
                    label: 'Booked', index: 0, height: height, width: width),
                BookingTabItem(
                    label: 'Completed', index: 1, height: height, width: width),
                BookingTabItem(
                    label: 'Canceled', index: 2, height: height, width: width),
              ],
            ),
            SizedBox(height: height * 0.025),
            Obx(() {
              final list = controller.currentList;
              if (list.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: height * 0.2),
                    child: AppTextPoppins(
                      text: "No bookings found.",
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textGrey,
                    ),
                  ),
                );
              }

              return Column(
                children: list.map((booking) {
                  return GestureDetector(
                    onTap: () {
                      final orderId = booking['id']; // 👈 Extract order ID
                      final tourId = booking['tourId']; // 👈 Extract tour ID

                      if (orderId != null &&
                          orderId.isNotEmpty &&
                          tourId != null &&
                          tourId.isNotEmpty) {
                        controller.fetchBookingDetails(
                            context, orderId, tourId);
                        print(
                            "------------------------------------------------------${tourId}");
                      } else {
                        Fluttertoast.showToast(
                            msg: "Order ID or Tour ID not available.");
                      }
                    },
                    child: BookingCard(
                      booking: booking,
                      selectedTab: controller.selectedTab.value,
                    ),
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class BookingTabItem extends StatelessWidget {
  final String label;
  final int index;
  final double height;
  final double width;

  BookingTabItem({
    super.key,
    required this.label,
    required this.index,
    required this.height,
    required this.width,
  });

  final BookingHistoryController controller =
      Get.find<BookingHistoryController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedTab.value == index;
      return GestureDetector(
        onTap: () {
          controller.changeTab(index);

          if (index == 0 && controller.completedList.isEmpty) {
            controller.fetchActiveOrders(context); // Active tab
          }

          if (index == 1 && controller.completedList.isEmpty) {
            controller.fetchCompletedOrders(context); // Completed tab
          }

          if (index == 2 && controller.canceledList.isEmpty) {
            controller.fetchCancelledOrders(context); // Canceled tab
          }
        },
        child: Container(
          height: height * 0.05,
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(80),
            border: Border.all(color: AppColors.textGrey.withOpacity(0.1)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppTextPoppins(
                text: label,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ],
          ),
        ),
      );
    });
  }
}
