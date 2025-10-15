// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/booking_detail_model.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_screen_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/constants/app_text.dart';

class BookingDetailsScreen extends StatelessWidget {
  BookingDetailsScreen({
    super.key,
  });
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;
    final booking = controller.bookingDetail.value;

    return SafeArea(
      bottom: true,
      top: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: AppColors.white,
          title: AppTextPoppins(
            text: AppText.bookingDetails,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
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
                    context.pushNamed(RouteConstants.tripDetailScreen,
                        extra: controller.selectedTourId.value);
                  },
                  child: CacheImage(
                    image: booking?.images!.first ??
                        'https://kaki-server.onrender.com/uploads/tour/image1.jpg',
                    width: w * 0.7,
                    height: h * 0.28,
                    fit: BoxFit.cover,
                    errorWidget: SvgPicture.asset(
                      AppSvgs.logoIcon,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ),
              SizedBox(height: h * 0.02),

              // Title
              AppTextPoppins(
                text: booking!.title ?? '',
                fontSize: w * 0.05,
                fontWeight: FontWeight.w600,
                color: AppColors.greenColor,
              ),
              SizedBox(height: h * 0.005),

              // Agency
              AppTextInter(
                text: "Agency: ${booking.hostedBy ?? ''}",
                fontSize: w * 0.035,
                fontWeight: FontWeight.w500,
                color: AppColors.textGrey,
              ),
              SizedBox(height: h * 0.02),

              // Booking Info Card
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withAlpha((0.1 * 255).round()),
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
                        color: booking.cancelledOn!.isEmpty
                            ? AppColors.bookedContainer
                            : AppColors.containerLightOrange,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextPoppins(
                            text: booking.cancelledOn!.isEmpty
                                ? "Booked On"
                                : "Cancelled On",
                            fontSize: w * 0.04,
                            fontWeight: FontWeight.w500,
                            color: booking.cancelledOn!.isEmpty
                                ? AppColors.primary
                                : AppColors.redColor,
                          ),
                          AppTextPoppins(
                            text: booking.cancelledOn!.isEmpty
                                ? booking.bookedOn ?? ''
                                : booking.cancelledOn ?? '',
                            fontSize: w * 0.035,
                            fontWeight: FontWeight.w500,
                            color: AppColors.shadeBlack,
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
                            value: booking.dateRange ?? '',
                          ),
                          SizedBox(height: h * 0.01),
                          bookingDetailRow(context,
                              title: "Guests",
                              value:
                                  "${booking.adults} Adults${(booking.children ?? 0) > 0 ? ' and ${booking.children} Child' : ''}",
                              isLink: true,
                              textDecoration: TextDecoration.underline),
                          SizedBox(height: h * 0.01),
                          bookingDetailRow(
                            context,
                            title: "Order ID",
                            value: booking.orderId ?? '',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: h * 0.03),

              // Feedback Section
              controller.isBookingCompleted(booking.id ?? '')
                  ? FeedbackExpandableSection(
                      tourId: controller.selectedTourId.value,
                    )
                  : const SizedBox.shrink(),

              SizedBox(height: h * 0.03),
              // Guests Details Section
              if ((booking.guests ?? []).isNotEmpty) ...[
                Column(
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
                            offset: Offset(0, 3),
                          )
                        ],
                      ),
                      child: Column(
                        children: List.generate(
                          booking.guests!.length, // guests length
                          (index) => ExpandableGuestCard(
                            index: index,
                            guest: booking.guests![index], // Pass guest data
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              controller.bookedList.any((b) => b['id'] == booking.id) &&
                      (booking.cancelledOn?.isEmpty ?? true)
                  ? booking.freeCancellation == true
                      ? InkWell(
                          onTap: () {
                            BookingScreenBottomsheet.showCancelOrderBottom(
                              context,
                              controller: controller.cancelOrderController,
                              proceedTap: () {
                                controller.cancelBookedOrder(
                                  context,
                                  controller.selectedId.value,
                                );
                              },
                            );
                          },
                          child: AppTextInter(
                            text: 'Cancel Booking',
                            color: AppColors.redColor,
                            fontSize: AppSizer.fontSize16,
                            textDecoration: TextDecoration.underline,
                          ),
                        )
                      : Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(w * 0.02),
                          width: w * 0.9,
                          decoration: BoxDecoration(
                              color:
                                  AppColors.grey.withAlpha((0.2 * 255).round()),
                              border: Border.all(
                                  width: w * 0.001, color: AppColors.grey),
                              borderRadius: BorderRadius.circular(w * .025)),
                          child: AppTextPoppins(
                            text: 'Free cancellation period has passed',
                            fontSize: w * 0.035,
                            color: AppColors.redColor,
                          ),
                        )
                  : controller.isBookingCanceled(booking.id ?? '')
                      ? Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(w * 0.02),
                          width: w * 0.9,
                          decoration: BoxDecoration(
                              color:
                                  AppColors.grey.withAlpha((0.2 * 255).round()),
                              border: Border.all(
                                  width: w * 0.001, color: AppColors.grey),
                              borderRadius: BorderRadius.circular(w * .025)),
                          child: AppTextPoppins(
                            text: booking.refundStatus ?? '',
                            fontSize: w * 0.035,
                            color: AppColors.redColor,
                          ),
                        )
                      : const SizedBox.shrink(),

              SizedBox(
                height: h * .05,
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget bookingDetailRow(
  BuildContext context, {
  required String title,
  required String value,
  TextDecoration? textDecoration,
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
        textDecoration: textDecoration,
      ),
    ],
  );
}

Widget buildInputField(
    BuildContext context, String label, TextEditingController? controller,
    {TextInputType keyboardType = TextInputType.text,
    String? filledvalue,
    bool isReadOnly = false,
    Function(String)? onChanged}) {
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
        readOnly: isReadOnly,
        controller: controller,
        onChanged: onChanged,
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
  final bool isRemove;
  final Guest guest;
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  ExpandableGuestCard({
    super.key,
    required this.index,
    required this.guest, // ✅ required guest parameter
    this.isRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () => controller.toggleExpansion(index),
      child: Container(
        margin: EdgeInsets.only(bottom: h * 0.015),
        padding:
            EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.015),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha((.15 * 255).round()),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Obx(() {
              final isExpanded = controller.isExpandedList[index];
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppTextPoppins(
                    text: "Traveler ${index + 1}",
                    fontSize: w * 0.04,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: w * 0.07,
                    color: AppColors.black,
                  ),
                ],
              );
            }),

            // Collapsed or Expanded details
            Obx(() {
              final isExpanded = controller.isExpandedList[index];

              if (!isExpanded) {
                return Padding(
                  padding: EdgeInsets.only(top: h * 0.01),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppTextInter(
                          text: guest.name ?? 'N/A',
                          fontSize: AppSizer.fontSize14,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      AppTextInter(
                        text: "Age: ${guest.age ?? 'N/A'}",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Name",
                      TextEditingController(text: guest.name ?? ''),
                      isReadOnly: true),
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Passport number",
                      TextEditingController(text: guest.passportNumber ?? ''),
                      isReadOnly: true),
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Age",
                      TextEditingController(text: guest.age?.toString() ?? ''),
                      keyboardType: TextInputType.number, isReadOnly: true),
                  SizedBox(height: h * 0.015),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class FeedbackExpandableSection extends StatelessWidget {
  final String tourId;
  FeedbackExpandableSection({super.key, required this.tourId});

  final BookingHistoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    // Listen to the reactive variables
    final existingRating = controller.existingRating?.value;
    final existingReview = controller.existingReview?.value;

    final hasSubmittedFeedback = existingRating != null &&
        existingReview != null &&
        existingReview.isNotEmpty;

    if (hasSubmittedFeedback) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.02),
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
              text: "Your Review",
              fontSize: w * 0.045,
              fontWeight: FontWeight.w600,
              color: AppColors.greenColor,
            ),
            SizedBox(height: h * 0.01),
            RatingBarIndicator(
              rating: existingRating.toDouble(),
              itemBuilder: (context, _) => SvgPicture.asset(
                AppSvgs.ratingIconStar,
                colorFilter:
                    ColorFilter.mode(AppColors.ratingIcon, BlendMode.srcIn),
                height: w * .093,
              ),
              itemCount: 5,
              itemPadding: EdgeInsets.all(w * .01),
              unratedColor: AppColors.grey.withAlpha((.3 * 255).round()),
            ),
            SizedBox(height: h * 0.02),
            Align(
              alignment: Alignment.centerLeft,
              child: AppTextPoppins(
                text: "Review",
                fontSize: w * 0.04,
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: h * 0.01),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(w * 0.03),
              decoration: BoxDecoration(
                  color: AppColors.grey.withAlpha((0.1 * 255).round()),
                  borderRadius: BorderRadius.circular(w * .035),
                  border: Border.all(width: w * .0005)),
              child: AppTextInter(
                text: existingReview,
                fontSize: w * 0.035,
                color: AppColors.shadeBlack,
                maxLines: 5,
              ),
            ),
          ],
        ),
      );
    }

    // If feedback not submitted, show interactive section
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
              RatingBar.builder(
                initialRating: controller.rating.value,
                minRating: 1,
                itemPadding: EdgeInsets.all(w * .01),
                direction: Axis.horizontal,
                allowHalfRating: false,
                itemCount: 5,
                unratedColor: AppColors.grey.withAlpha((.3 * 255).round()),
                itemBuilder: (context, _) => SvgPicture.asset(
                  AppSvgs.ratingIconStar,
                  colorFilter:
                      ColorFilter.mode(AppColors.ratingIcon, BlendMode.srcIn),
                  height: w * .093,
                ),
                onRatingUpdate: (value) {
                  controller.rating.value = value;
                  controller.isExpanded.value = true;
                },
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
                        borderRadius: BorderRadius.circular(8),
                      ),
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
                    onPressed: () {
                      BookingScreenBottomsheet.submitReviewAndRating(context,
                          onTap: () async {
                        controller.postRatingAndReview(
                            context, tourId, controller.selectedId.value);
                      });
                    },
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
