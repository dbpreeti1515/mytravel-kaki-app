import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/widgets/booking_screen_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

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
