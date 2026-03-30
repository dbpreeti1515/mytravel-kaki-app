import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_screen_bottomsheet.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/expandable_guestcard.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/feedback_expandable.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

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

    // var image = "";

    // if (booking?.image?.isEmpty ?? true) {
    //   image = "https://kaki-server.onrender.com/uploads/tour/image1.jpg";
    // } else {
    //   image = booking?.image ?? "";
    // }

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        controller.rating.value = 0;
        controller.feedbackController.clear();
        controller.isExpanded.value = false;
      },
      child: SafeArea(
        bottom: true,
        top: false,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.white,
            title: AppTextPoppins(
              text: 'Booking Details',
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
                      image: booking?.image ??
                          "https://kaki-server.onrender.com/uploads/tour/image1.jpg",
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
                          color: booking.cancelledOn?.isEmpty ?? true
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
                              text: booking.cancelledOn?.isEmpty ?? true
                                  ? "Booked On"
                                  : "Cancelled On",
                              fontSize: w * 0.04,
                              fontWeight: FontWeight.w500,
                              color: booking.cancelledOn?.isEmpty ?? true
                                  ? AppColors.primary
                                  : AppColors.redColor,
                            ),
                            AppTextPoppins(
                              text: booking.cancelledOn?.isEmpty ?? true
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
                        ? Column(
                            children: [
                              SizedBox(height: h * 0.02),
                              CustomeButton(
                                buttonWidth: w * 0.6,
                                buttonHeight: h * 0.045,
                                text: 'Cancel Booking',
                                borderRadius: w * 0.025,
                                colour: AppColors.cancledColor,
                                borderWidth: 0,
                                textColour: AppColors.white,
                                onPressed: () {
                                  BookingScreenBottomsheet
                                      .showCancelOrderBottom(
                                    context,
                                    controller:
                                        controller.cancelOrderController,
                                    formKey: GlobalKey<FormState>(),
                                    proceedTap: () {
                                      controller.cancelBookedOrder(
                                        context,
                                        controller.selectedId.value,
                                      );
                                    },
                                  );
                                },
                              ),
                              SizedBox(height: h * 0.01),
                              AppTextPoppins(
                                text: booking.policy ?? "",
                                fontSize: w * 0.035,
                                color: AppColors.shelterGrey,
                              ),
                            ],
                          )
                        : Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.all(w * 0.02),
                            width: w * 0.9,
                            decoration: BoxDecoration(
                                color: AppColors.grey
                                    .withAlpha((0.1 * 255).round()),
                                border: Border.all(
                                    width: w * 0.001, color: AppColors.grey),
                                borderRadius: BorderRadius.circular(w * .025)),
                            child: AppTextPoppins(
                              text: booking.policy ?? "",
                              fontSize: w * 0.035,
                              color: AppColors.shelterGrey,
                            ),
                          )
                    : controller.isBookingCanceled(booking.id ?? '')
                        ? Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.all(w * 0.02),
                            width: w * 0.9,
                            decoration: BoxDecoration(
                                color: AppColors.grey
                                    .withAlpha((0.1 * 255).round()),
                                border: Border.all(
                                    width: w * 0.001, color: AppColors.grey),
                                borderRadius: BorderRadius.circular(w * .025)),
                            child: AppTextPoppins(
                              text: booking.refundStatus ?? '',
                              fontSize: w * 0.035,
                              color: AppColors.shelterGrey,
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
