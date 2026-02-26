import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';

class TravelExperienceCard extends StatelessWidget {
  final String imagePath;
  final String category;
  final double rating;
  final int reviews;
  final String title;
  final String location;
  final String duration;
  final double price;
  final String? id;

  const TravelExperienceCard({
    super.key,
    required this.imagePath,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.title,
    required this.location,
    required this.duration,
    this.id,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final cardWidth = mq.size.width * 0.45;
    final radius = 16.0;

    return GestureDetector(
      onTap: () {
        context.pushNamed(RouteConstants.tripDetailScreen, extra: id ?? "");
      },
      child: Container(
        width: cardWidth,
        margin: EdgeInsets.only(bottom: mq.size.height * 0.02),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha((0.05 * 255).round()),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image
            SizedBox(
              height: mq.size.width * 0.4,
              child: ClipRRect(
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(radius)),
                child: imagePath.endsWith(".svg")
                    ? SvgPicture.asset(
                        imagePath,
                        width: cardWidth,
                        fit: BoxFit.cover,
                      )
                    : CacheImage(
                        image: imagePath,
                        isNetworkImage: true,
                        width: cardWidth,
                        fit: BoxFit.cover,
                        errorWidget: Center(
                          child: SvgPicture.asset(
                            AppSvgs.logoIcon,
                            width: mq.size.width * 0.25,
                            height: mq.size.width * 0.15,
                            fit: BoxFit.contain,
                          ),
                        )),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                left: mq.size.width * 0.015,
                right: mq.size.width * 0.015,
                top: mq.size.height * 0.015,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextPoppins(
                          text: category,
                          fontSize: mq.size.width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade700,
                          maxLines: 1,
                        ),
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(AppSvgs.rateIcon,
                              height: mq.size.width * 0.035),
                          SizedBox(width: mq.size.width * 0.01),
                          AppTextPoppins(
                            text: rating.toStringAsFixed(1),
                            fontSize: mq.size.width * 0.03,
                            fontWeight: FontWeight.w600,
                          ),
                          AppTextPoppins(
                            text: "($reviews)",
                            fontSize: mq.size.width * 0.03,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Title
                  SizedBox(
                    child: AppTextPoppins(
                      text: title,
                      fontSize: mq.size.width * 0.035,
                      fontWeight: FontWeight.w600,
                      maxLines: 2,
                    ),
                  ),

                  // Location + Duration
                  if (location.isNotEmpty || duration.isNotEmpty) ...[
                    AppTextInter(
                      text:
                          "$location ${duration.isNotEmpty ? "• $duration" : ""}",
                      fontSize: mq.size.width * 0.03,
                      color: Colors.grey.shade700,
                      maxLines: 1,
                    ),
                  ],
                  // Price
                  Row(
                    children: [
                      AppTextInter(
                        text: "From ",
                        fontSize: mq.size.width * 0.03,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade700,
                      ),
                      SizedBox(
                        width: mq.size.width * 0.28,
                        child: AppTextInter(
                          text: "RM ${price.toStringAsFixed(2)} ",
                          fontSize: mq.size.width * 0.032,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                  AppTextInter(
                    text: "per person",
                    fontSize: mq.size.width * 0.025,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey.shade700,
                    maxLines: 1,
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
