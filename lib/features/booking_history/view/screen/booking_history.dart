// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_card.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_text.dart';

class BookingHistoryScreen extends StatelessWidget {
  BookingHistoryScreen({super.key});
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    Future.microtask(() {
      controller.fetchActiveOrders(context);
    });

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: AppTextPoppins(
            text: AppText.bookingHistory,
            fontSize: AppSizer.fontSize18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
      ),
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: () async {
          // ✅ Call appropriate API based on selected tab
          final selectedTab = controller.selectedTab.value;
          if (selectedTab == 0) {
            await controller.fetchActiveOrders(context);
          } else if (selectedTab == 1) {
            await controller.fetchCompletedOrders(context);
          } else if (selectedTab == 2) {
            await controller.fetchCancelledOrders(context);
          }
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  height - MediaQuery.of(context).padding.top - kToolbarHeight,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.02),

                // 🔹 Tabs
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BookingTabItem(
                        label: 'Booked',
                        index: 0,
                        height: height,
                        width: width),
                    BookingTabItem(
                        label: 'Completed',
                        index: 1,
                        height: height,
                        width: width),
                    BookingTabItem(
                        label: 'Canceled',
                        index: 2,
                        height: height,
                        width: width),
                  ],
                ),
                SizedBox(height: height * 0.025),

                // 🔹 Booking List
                Obx(() {
                  final list = controller.currentList;
                  if (list.isEmpty) {
                    return SizedBox(
                      height: height * 0.5,
                      child: Center(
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
                      final orderId = booking['id']?.toString() ?? '';
                      final tourId = booking['tourId']?.toString() ?? '';

                      return GestureDetector(
                        onTap: () {
                          if (orderId.isNotEmpty && tourId.isNotEmpty) {
                            final policy = booking['policy'] ?? '';
                            controller.fetchBookingDetails(
                                context, orderId, tourId, policy);
                          } else {
                            Fluttertoast.showToast(
                              msg: "Order ID or Tour ID not available.",
                              backgroundColor: AppColors.redColor,
                              textColor: Colors.white,
                            );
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

          // ✅ Correct API Calls for Tabs
          if (index == 0 && controller.bookedList.isEmpty) {
            controller.fetchActiveOrders(context);
          } else if (index == 1 && controller.completedList.isEmpty) {
            controller.fetchCompletedOrders(context);
          } else if (index == 2 && controller.canceledList.isEmpty) {
            controller.fetchCancelledOrders(context);
          }
        },
        child: Container(
          height: height * 0.05,
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(80),
            border: Border.all(
                color: AppColors.textGrey.withAlpha((0.1 * 255).round())),
          ),
          child: Center(
            child: AppTextPoppins(
              text: label,
              fontSize: AppSizer.fontSize13,
              fontWeight: FontWeight.w500,
              color: isSelected ? AppColors.white : AppColors.black,
            ),
          ),
        ),
      );
    });
  }
}
