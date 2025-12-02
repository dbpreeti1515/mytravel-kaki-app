import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  final int selectedTab;

  const BookingCard(
      {super.key, required this.booking, required this.selectedTab});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.only(bottom: h * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textGrey1.withAlpha((0.2 * 255).round()),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(w * 0.04),
            child: Row(
              children: [
                SizedBox(
                  width: w * .2,
                  height: w * .2,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CacheImage(
                      image: booking['imageUrl'] ??
                          'https://kaki-server.onrender.com/uploads/tour/image1.jpg',
                      width: w * 0.25,
                      height: h * 0.11,
                      fit: BoxFit.cover,
                      errorWidget: SvgPicture.asset(
                        AppSvgs.logoIcon,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: w * 0.04),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextInter(
                            text: booking['category'] ?? '',
                            fontSize: AppSizer.fontSize12,
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.w600,
                          ),
                          Row(
                            children: [
                              Icon(Icons.star,
                                  size: AppSizer.fontSize16,
                                  color: Colors.amber),
                              SizedBox(width: w * 0.01),
                              AppTextPoppins(
                                text: booking['rating'] ?? '',
                                fontSize: AppSizer.fontSize14,
                                color: AppColors.textGrey,
                                fontWeight: FontWeight.w500,
                              ),
                              AppTextPoppins(
                                text: " (${booking['reviews']})",
                                fontSize: AppSizer.fontSize10,
                                color: AppColors.textGrey,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: h * 0.005),
                      AppTextPoppins(
                        text: booking['title'] ?? '',
                        fontSize: w * 0.035,
                        fontWeight: FontWeight.w500,
                      ),
                      AppTextInter(
                        text: "${booking['location']} ${booking['duration']}",
                        fontSize: w * 0.035,
                        color: AppColors.textGrey1,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: h * 0.01),
          if (selectedTab == 2)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: h * 0.014,
              ),
              decoration: BoxDecoration(
                color: AppColors.containerLightOrange,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppTextPoppins(
                    text: "Cancelled On",
                    fontSize: w * 0.035,
                    color: AppColors.cancledColor,
                    fontWeight: FontWeight.w600,
                  ),
                  AppTextPoppins(
                    text: booking['canceledOn'] ?? '',
                    fontSize: w * 0.035,
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            )
          else if (selectedTab == 1)
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: h * 0.012,
              ),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Divider(color: AppColors.containerLightOrange),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(AppSvgs.rateIcon),
                          SizedBox(width: w * 0.02),
                          AppTextPoppins(
                            text: "Rate Us",
                            fontSize: w * 0.035,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ornageColor,
                          ),
                        ],
                      ),
                      RatingBarIndicator(
                        rating: booking['userRatingValue'] ?? 0,
                        itemBuilder: (context, _) => SvgPicture.asset(
                          AppSvgs.ratingIconStar,
                          colorFilter: ColorFilter.mode(
                              AppColors.ratingIcon, BlendMode.srcIn),
                        ),
                        itemSize: w * 0.05,
                        itemCount: 5,
                        itemPadding: EdgeInsets.all(w * .002),
                        unratedColor:
                            AppColors.grey.withAlpha((.3 * 255).round()),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.0,
                // vertical: h * 0.012,
              ),
              decoration: BoxDecoration(
                // color: AppColors.textGrey.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * 0.04,
                    ),
                    child: Column(
                      children: [
                        Divider(color: AppColors.containerLightOrange),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppTextPoppins(
                              text: "Date",
                              fontSize: w * 0.035,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textGrey,
                            ),
                            AppTextPoppins(
                              text: booking['date'] ?? '',
                              fontSize: w * 0.035,
                            ),
                          ],
                        ),
                        SizedBox(height: h * 0.01),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppTextPoppins(
                              text: "Guests",
                              fontSize: w * 0.035,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textGrey,
                            ),
                            Row(
                              children: [
                                AppTextPoppins(
                                  text: booking['guests'] ?? '',
                                  fontSize: w * 0.035,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Divider(color: AppColors.containerLightOrange),
                        SizedBox(height: h * 0.01),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: h * 0.004),
                              child: SvgPicture.asset(AppSvgs.greyClockIcon),
                            ),
                            SizedBox(width: w * 0.01),
                            Flexible(
                              child: AppTextPoppins(
                                text: booking['policy'] ?? '',
                                fontSize: w * 0.033,
                                color: AppColors.textGrey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: h * 0.02),
                      ],
                    ),
                  ),

                  // Total row
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xffF3F3F3),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: w * 0.04, vertical: h * 0.01),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Total",
                                      style: TextStyle(
                                        fontSize: w * 0.035,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: " (RM)",
                                      style: TextStyle(
                                        fontSize: w * 0.031,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              AppTextPoppins(
                                text: "Inclusive of all taxes.",
                                fontSize: w * 0.035,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textGrey,
                              ),
                            ],
                          ),
                          AppTextPoppins(
                            text: 'RM ${booking['totalAmount']}',
                            fontSize: w * 0.035,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
