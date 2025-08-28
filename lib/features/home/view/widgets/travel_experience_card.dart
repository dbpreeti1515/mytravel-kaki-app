import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';

class TravelExperienceCard extends StatelessWidget {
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
    this.pickup,
    required this.price,
    this.width,
    this.height,
    this.imgHeight,
  });

  @override
  Widget build(BuildContext context) {
    final heightMedia = MediaQuery.sizeOf(context).height;
    // final widthMedia = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: () {
        // print("-------------------tripId : $id");
        context.pushNamed(RouteConstants.tripDetailScreen, extra: id ?? "");
      },
      child: Container(
        width: width,
        // height: height,
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
          children: [
            /// Image
            (imagePath.endsWith(".svg"))
                ? ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                    child: SvgPicture.asset(
                      imagePath,
                      width: width ?? AppSizer.width,
                      height: imgHeight ?? 160,
                      fit: BoxFit.scaleDown,
                    ))
                : ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                    child: CacheImage(
                        image: imagePath,
                        isNetworkImage: true,
                        width: width ?? AppSizer.width,
                        height: imgHeight ?? 160,
                        fit: BoxFit.cover,
                        errorWidget: Image.network(
                          "https://picsum.photos/id/237/200/300",
                          width: width,
                          height: imgHeight ?? 160,
                          fit: BoxFit.cover,
                        )),
                  ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Category + Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppTextPoppins(
                        text: category,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(AppSvgs.rateIcon, height: 16),
                          const SizedBox(width: 4),
                          AppTextPoppins(
                            text: "$rating ",
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          AppTextPoppins(
                            text: "($reviews)",
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: heightMedia * 0.01),

                  /// Title
                  AppTextPoppins(
                    text: title,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                  ),

                  SizedBox(height: heightMedia * 0.01),

                  /// Location + Duration
                  AppTextInter(
                    text: "$location • $duration",
                    fontSize: heightMedia * 0.015,
                    color: Colors.grey.shade700,
                  ),

                  if (pickup != null) ...[
                    const SizedBox(height: 4),
                    AppTextPoppins(
                      text: pickup!,
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ],

                  const SizedBox(height: 6),

                  // Price
                  Row(
                    children: [
                      AppTextInter(
                        text: "From ",
                        fontSize: heightMedia * 0.016,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade700,
                      ),
                      AppTextInter(
                        text: "\$${price.toStringAsFixed(0)} ",
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      AppTextInter(
                        text: "per person",
                        fontSize: heightMedia * 0.016,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade700,
                      ),
                    ],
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
