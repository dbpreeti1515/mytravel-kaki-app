// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_card.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';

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
        elevation: 3,
        centerTitle: true,
        shadowColor: AppColors.grey.withAlpha((0.3 * 255).round()),
        title: AppTextPoppins(
          text: 'Booking History',
          fontSize: AppSizer.fontSize18,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      ),
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: () async {
          final selectedTab = controller.selectedTab.value;
          if (selectedTab == 0) {
            await controller.fetchActiveOrders(context);
          } else if (selectedTab == 1) {
            await controller.fetchCompletedOrders(context);
          } else {
            await controller.fetchCancelledOrders(context);
          }
        },
        child: CustomScrollView(
          slivers: [
            /// 🔹 Sticky Tabs
            SliverPersistentHeader(
              pinned: true,
              delegate: _BookingTabHeader(
                height: height,
                width: width,
              ),
            ),

            Obx(() {
              if (controller.isLoading.value) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                  ),
                );
              }

              final list = controller.currentList;

              if (list.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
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

              return SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final booking = list[index];
                      final orderId = booking['id']?.toString() ?? '';
                      final tourId = booking['tourId']?.toString() ?? '';

                      return GestureDetector(
                        onTap: () {
                          if (orderId.isNotEmpty && tourId.isNotEmpty) {
                            controller.fetchBookingDetails(
                              context,
                              orderId,
                              tourId,
                              booking['policy'] ?? '',
                            );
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
                    },
                    childCount: list.length,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _BookingTabHeader extends SliverPersistentHeaderDelegate {
  final double height;
  final double width;

  _BookingTabHeader({required this.height, required this.width});

  final BookingHistoryController controller =
      Get.find<BookingHistoryController>();

  @override
  double get minExtent => height * 0.08;

  @override
  double get maxExtent => height * 0.08;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      alignment: Alignment.center,
      child: Row(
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
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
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
