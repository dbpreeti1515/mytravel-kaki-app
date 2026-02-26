import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class AvailableExperienceCard extends StatelessWidget {
  final String imagePath;
  final String category;
  final double rating;
  final int reviews;
  final String title;
  final String location;
  final String duration;
  final String? pickup;
  final double price;
  final double? width;
  final double? height;
  final double? imgHeight;
  final String? id;

  const AvailableExperienceCard({
    super.key,
    required this.imagePath,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.title,
    required this.location,
    required this.duration,
    this.pickup,
    required this.price,
    this.width,
    this.height,
    this.imgHeight,
    this.id,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return InkWell(
      onTap: () {
        context.pushNamed(RouteConstants.tripDetailScreen, extra: id ?? "");
      },
      child: Container(
        margin: EdgeInsets.only(bottom: mq.width * .03),
        // height: mq.height * .14,
        padding: EdgeInsets.all(mq.width * .025),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha((0.05 * 255).round()),
              blurRadius: 12,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(mq.width * .035),
              child: CacheImage(
                image: imagePath,
                isNetworkImage: true,
                width: mq.width * .25,
                height: mq.width * .25,
                fit: BoxFit.cover,
                errorWidget: SvgPicture.asset(
                  AppSvgs.logoIcon,
                  width: mq.width * .25,
                  height: mq.width * .25,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
            SizedBox(width: mq.width * .028),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row (category + rating)
                  Row(
                    children: [
                      Expanded(
                        child: AppTextPoppins(
                          text: category,
                          fontSize: AppSizer.fontSize14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shelterGrey,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(AppSvgs.rateIcon, height: 16),
                          const SizedBox(width: 4),
                          AppTextPoppins(
                            text: "$rating ",
                            fontSize: AppSizer.fontSize14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.shelterGrey,
                          ),
                          AppTextPoppins(
                            text: "($reviews)",
                            fontSize: AppSizer.fontSize11,
                            color: AppColors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Title
                  AppTextInter(
                    text: title,
                    fontSize: AppSizer.fontSize16,
                    color: AppColors.shelterBlack,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),

                  // Price Row
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      AppTextInter(
                        text: "From ",
                        fontSize: AppSizer.fontSize14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade700,
                      ),
                      AppTextInter(
                        text: "RM ${price.toStringAsFixed(2)} ",
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ornageColor,
                      ),
                      AppTextInter(
                        text: "per person",
                        fontSize: AppSizer.fontSize14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade700,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
