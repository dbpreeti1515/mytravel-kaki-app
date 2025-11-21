// Reviews Tab
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class ReviewsTabView extends StatelessWidget {
  ReviewsTabView({super.key});

  final tripController = Get.put(TripController());

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final numberOfUsersRated =
        tripController.tourDetail.value.numberOfUsersRated ?? 0;
    double averageRating = double.parse(
        tripController.tourDetail.value.averageRating!.toStringAsFixed(2));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextPoppins(
              text: 'All Reviews ($numberOfUsersRated)',
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.shadeBlack),
          SizedBox(height: AppSizer.height * 0.016),
          Container(
            padding: EdgeInsets.all(AppSizer.height * 0.016),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizer.cardRadiusMd),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A838BB4),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                AppTextPoppins(
                    text: '$averageRating',
                    fontSize: mq.width * .075,
                    fontWeight: FontWeight.bold,
                    color: AppColors.shadeBlack),
                SizedBox(width: AppSizer.width * 0.02),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      spacing: AppSizer.width * 0.008,
                      children: List.generate(5, (index) {
                        double rating = averageRating;
                        if (index < rating.toInt()) {
                          // Full star
                          return SvgPicture.asset(
                            AppSvgs.rateIcon,
                            width: AppSizer.width * 0.04,
                            height: AppSizer.width * 0.04,
                            colorFilter: ColorFilter.mode(
                                AppColors.ratingIcon, BlendMode.srcIn),
                          );
                        } else if (index == rating.toInt() && rating % 1 != 0) {
                          // Half star
                          return SvgPicture.asset(
                            AppSvgs.halfStarIcon,
                            width: AppSizer.width * 0.04,
                            height: AppSizer.width * 0.04,
                            colorFilter: ColorFilter.mode(
                                AppColors.ratingIcon, BlendMode.srcIn),
                          );
                        } else {
                          // Empty star
                          return SvgPicture.asset(
                            AppSvgs.rateIconUnfill,
                            width: AppSizer.width * 0.035,
                            height: AppSizer.width * 0.035,
                            colorFilter: ColorFilter.mode(
                                AppColors.ratingIcon, BlendMode.srcIn),
                          );
                        }
                      }),
                    ),
                    SizedBox(height: AppSizer.height * 0.004),
                    AppTextPoppins(
                        text: numberOfUsersRated > 1
                            ? "Based on $numberOfUsersRated  Reviews"
                            : 'Based on $numberOfUsersRated  Review',
                        fontSize: AppSizer.fontSize12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textGrey1),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return _buildReviewCard(
                  tripController.tourDetail.value.reviews![index]);
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: AppSizer.height * 0.016);
            },
            itemCount: tripController.tourDetail.value.reviews!.length,
          ),
        ],
      ),
    );
  }
}

// Review Card with updated
Widget _buildReviewCard(Review review) {
  return Container(
    padding: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1A838BB4),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFFE8ECEA),
                  child: AppTextPoppins(
                      text: review.reviewerName!.substring(0, 1),
                      fontSize: AppSizer.fontSize16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.shadeBlack),
                ),
                SizedBox(width: AppSizer.width * 0.012),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextPoppins(
                        text: review.reviewerName!,
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.shadeBlack),
                    AppTextPoppins(
                        text: review.addedAt!,
                        fontSize: AppSizer.fontSize12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textGrey1),
                  ],
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppSvgs.rateIcon,
                  width: AppSizer.width * 0.04,
                  colorFilter:
                      ColorFilter.mode(AppColors.ratingIcon, BlendMode.srcIn),
                ),
                SizedBox(width: AppSizer.width * 0.01),
                AppTextPoppins(
                    text: '${review.rating!}',
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.shadeBlack),
              ],
            )
          ],
        ),
        SizedBox(height: AppSizer.height * 0.016),
        AppTextPoppins(
            text: review.message!,
            fontSize: AppSizer.fontSize14,
            fontWeight: FontWeight.w400,
            color: AppColors.textGrey1),
      ],
    ),
  );
}
