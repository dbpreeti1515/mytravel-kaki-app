// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_detils_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_text.dart';

class BookingDetailsScreen extends StatelessWidget {
  BookingDetailsScreen({
    super.key,
  });
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  final booking = {
    "imageUrl": AppImages.dummyPlaceFour,
    "title": "Double Dreams in Paris",
    "agency": "City Breaks Agency",
    "bookedOn": "12 Jan 2025",
    "dateRange": "Jan 16 - Jan 20, 2025",
    "guests": "2 Adults and 1 Child",
    "orderId": "1212352151484",
  };

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AppTextPoppins(
              text: AppText.bookingDetails,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            Container()
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: w * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: h * 0.02),

            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: GestureDetector(
                onTap: () {
                  context.pushNamed(RouteConstants.tripDetailScreen);
                },
                child: Image.asset(
                  booking["imageUrl"] ?? AppImages.dummyPlaceFour,
                  width: w * 0.7,
                  height: h * 0.28,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: h * 0.02),

            // Title
            AppTextPoppins(
              text: booking["title"] ?? '',
              fontSize: w * 0.05,
              fontWeight: FontWeight.w600,
              color: AppColors.greenColor,
            ),
            SizedBox(height: h * 0.005),

            // Agency
            AppTextInter(
              text: "Agency: ${booking["agency"] ?? ''}",
              fontSize: w * 0.035,
              fontWeight: FontWeight.w500,
              color: AppColors.textGrey,
            ),
            SizedBox(height: h * 0.02),

            // Booking Info Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.1 * 255).round()),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Booked On header
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.04,
                      vertical: h * 0.015,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTextPoppins(
                          text: "Booked On",
                          fontSize: w * 0.04,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                        AppTextPoppins(
                          text: booking["bookedOn"] ?? '',
                          fontSize: w * 0.035,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),

                  // Booking Details
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.04,
                      vertical: h * 0.015,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bookingDetailRow(
                          context,
                          title: "Date",
                          value: booking["dateRange"] ?? '',
                        ),
                        SizedBox(height: h * 0.01),
                        bookingDetailRow(
                          context,
                          title: "Guests",
                          value: booking["guests"] ?? '',
                          isLink: true,
                        ),
                        SizedBox(height: h * 0.01),
                        bookingDetailRow(
                          context,
                          title: "Order ID",
                          value: booking["orderId"] ?? '',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: h * 0.03),

            // Feedback Section
            FeedbackExpandableSection(),

            // Container(
            //   width: double.infinity,
            //   padding: EdgeInsets.symmetric(
            //     horizontal: w * 0.04,
            //     vertical: h * 0.02,
            //   ),
            //   decoration: BoxDecoration(
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(12),
            //     boxShadow: [
            //       BoxShadow(
            //         color: Colors.black12,
            //         blurRadius: 6,
            //         offset: Offset(0, 3),
            //       ),
            //     ],
            //   ),
            //   child: Column(
            //     children: [
            //       AppTextPoppins(
            //         text: "Your feedback matters!",
            //         fontSize: w * 0.045,
            //         fontWeight: FontWeight.w600,
            //         color: AppColors.greenColor,
            //       ),
            //       SizedBox(height: h * 0.01),
            //       AppTextInter(
            //         text:
            //             "Share your experience and help us improve – rate your service now!",
            //         fontSize: w * 0.035,
            //         color: AppColors.textGrey,
            //         textAlign: TextAlign.center,
            //       ),
            //       SizedBox(height: h * 0.02),
            //       // Rating Stars Placeholder
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: List.generate(
            //           5,
            //           (index) => Icon(Icons.star_border,
            //               color: Colors.amber, size: w * 0.08),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            SizedBox(height: h * 0.03),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.1 * 255).round()),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.04,
                      vertical: h * 0.015,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppTextPoppins(
                          text: "Guests Details",
                          fontSize: w * 0.04,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: h * 0.015),
                    padding: EdgeInsets.symmetric(
                        horizontal: w * 0.04, vertical: h * 0.015),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3))
                      ],
                    ),
                    child: Column(
                      children: [
                        ...List.generate(
                            3, (index) => ExpandableGuestCard(index: index)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget bookingDetailRow(
  BuildContext context, {
  required String title,
  required String value,
  bool isLink = false,
}) {
  final w = MediaQuery.of(context).size.width;
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      AppTextPoppins(
        text: title,
        fontSize: w * 0.035,
        fontWeight: FontWeight.w500,
        color: AppColors.textGrey,
      ),
      AppTextPoppins(
        text: value,
        fontSize: w * 0.035,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
        // decoration: isLink ? TextDecoration.underline : TextDecoration.none,
      ),
    ],
  );
}

Widget buildInputField(
    BuildContext context, String label, TextEditingController controller,
    {TextInputType keyboardType = TextInputType.text}) {
  final w = MediaQuery.of(context).size.width;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppTextPoppins(
        text: "$label *",
        fontSize: w * 0.035,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      SizedBox(height: 6),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    ],
  );
}

// ExpandableGuestCard widget
class ExpandableGuestCard extends StatelessWidget {
  final int index;
  bool isRemove;
  final BookingDetilsController controller = Get.put(BookingDetilsController());

  ExpandableGuestCard({super.key, required this.index, this.isRemove = false});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Obx(() {
      bool isExpanded = controller.isExpandedList[index];

      return Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: h * 0.015),
            padding:
                EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.015),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                    color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppTextPoppins(
                      text: "Traveler ${index + 1}",
                      fontSize: w * 0.04,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                    InkWell(
                      onTap: () => controller.toggleExpansion(index),
                      child: Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        size: w * 0.07,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h * 0.01),
                if (isExpanded)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildInputField(
                          context, "Name", controller.nameControllers[index]),
                      SizedBox(height: h * 0.015),
                      buildInputField(context, "Passport number",
                          controller.passportControllers[index]),
                      SizedBox(height: h * 0.015),
                      buildInputField(
                          context, "Age", controller.ageControllers[index],
                          keyboardType: TextInputType.number),
                      SizedBox(height: h * 0.015),
                      Align(
                          alignment: Alignment.bottomRight,
                          child: AppTextPoppins(
                            text: "Remove",
                            color: AppColors.errorColor,
                            fontSize: AppSizer.fontSize12,
                          )),
                    ],
                  )
                else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppTextPoppins(
                        text: controller.nameControllers[index].text,
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                      AppTextPoppins(
                        text: controller.ageControllers[index].text,
                        fontSize: w * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }
}

class FeedbackExpandableSection extends StatelessWidget {
  FeedbackExpandableSection({super.key});

  final BookingDetilsController controller = Get.put(BookingDetilsController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Obx(
      () => GestureDetector(
        onTap: controller.toggleExpanded,
        child: Container(
          width: double.infinity,
          padding:
              EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.02),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              AppTextPoppins(
                text: "Your feedback matters!",
                fontSize: w * 0.045,
                fontWeight: FontWeight.w600,
                color: AppColors.greenColor,
              ),
              SizedBox(height: h * 0.01),
              AppTextInter(
                text:
                    "Share your experience and help us improve – rate your service now!",
                fontSize: w * 0.035,
                color: AppColors.textGrey,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: h * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (index) => IconButton(
                    icon: Icon(
                      index < controller.selectedRating.value
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                      size: w * 0.08,
                    ),
                    onPressed: () => controller.selectRating(index + 1),
                  ),
                ),
              ),
              if (controller.isExpanded.value) ...[
                SizedBox(height: h * 0.02),
                Align(
                  alignment: Alignment.centerLeft,
                  child: AppTextPoppins(
                    text: "Share your thoughts about the service",
                    fontSize: w * 0.04,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: h * 0.01),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: w * 0.01),
                  child: TextFormField(
                    controller: controller.feedbackController,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: EdgeInsets.symmetric(vertical: h * 0.015),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: controller.submitFeedback,
                    child: AppTextPoppins(
                      text: "Submit Your Review",
                      fontSize: w * 0.04,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
