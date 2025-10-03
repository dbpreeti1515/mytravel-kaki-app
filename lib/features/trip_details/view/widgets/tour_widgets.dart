// ignore_for_file: invalid_use_of_protected_member

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../home/controller/home_controller.dart';
import '../../../home/view/widgets/travel_experience_card.dart';

Widget buildCategoryShimmer(double width, HomeController controller) {
  return SizedBox(
    height: 40,
    child: ListView.separated(
      padding: EdgeInsets.only(left: width * 0.05),
      scrollDirection: Axis.horizontal,
      itemCount: 5,
      separatorBuilder: (_, __) => SizedBox(width: width * 0.03),
      itemBuilder: (_, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        );
      },
    ),
  );
}

Widget buildCategoryList(double width, HomeController controller) {
  return SizedBox(
    height: 40,
    child: Obx(() {
      controller.categoryModel.value;
      return ListView.separated(
        padding: EdgeInsets.only(left: width * 0.05),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categoryModel.value.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.03),
        itemBuilder: (_, index) {
          final item = controller.categoryModel.value[index];
          return GestureDetector(
            onTap: () {
              log("-------------------cattt = ${controller.categoryModel.value[index].activate}");
              // test cases manage for tapping ALL category chip
              if (controller.categoryModel.value[index].name == "All") {
                log("__________ index = 0 and  ${controller.categoryModel.value[0].activate}");
                if (controller.categoryModel.value[0].activate == false) {
                  for (int i = 1;
                      i < controller.categoryModel.value.length;
                      i++) {
                    controller.categoryModel.value[i].activate = false;
                  }
                  controller.categoryModel.value[0].activate = true;
                }
              } else {
                controller.categoryModel.value[0].activate = false;

                if (item.activate == null) {
                  item.activate! == false;
                }
                //toggle item activate
                item.name != 'All'
                    ? item.activate = item.activate == false ? true : false
                    : null;
              }
              controller.categoryModel.refresh();
              controller.getPopularTours();
              log("------------");
              for (final item in controller.categoryModel.value) {
                log("id: ${item.id}, name: ${item.name}, activate: ${item.activate}");
              }
              log("------------");
            },
            child: Obx(() {
              controller.categoryModel.value;
              return Row(
                children: [
                  Container(
                    height: AppRes.height * 0.045,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: item.activate ?? false
                          ? const Color(0xFFFF9900)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        Image.network(item.image ?? "",
                            height: 18,
                            color: item.activate ?? false
                                ? Colors.white
                                : Colors.black,
                            errorBuilder: (context, error, stackTrace) {
                          return SvgPicture.asset(
                            AppSvgs.allCategoryIcon,
                            color: item.activate ?? false
                                ? Colors.white
                                : Colors.black,
                            height: 18,
                          );
                        }),
                        const SizedBox(width: 8),
                        AppTextPoppins(
                          text: item.name ?? "Unknown",
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: item.activate ?? false
                              ? Colors.white
                              : Colors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
          );
        },
      );
    }),
  );
}

Widget buildPopularTourShimmer(
    double height, double width, HomeController controller,
    {bool isHorizontalScroll = true}) {
  return isHorizontalScroll
      ? SizedBox(
          height: height * 0.3,
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (_, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.7,
                  margin: EdgeInsets.only(right: width * 0.03),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
          ),
        )
      : Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  height: 250,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
          ),
        );
}

Widget buildPopularTourList(
    double height, double width, HomeController controller,
    {bool isHorizontalScroll = true}) {
  return controller.popularTours.isNotEmpty
      ? isHorizontalScroll
          ? SizedBox(
              height: height * 0.4,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                scrollDirection: Axis.horizontal,
                itemCount: controller.popularTours.length,
                separatorBuilder: (_, __) => SizedBox(
                  width: width * 0.04,
                ),
                itemBuilder: (_, index) {
                  final popularTours = controller.popularTours[index];
                  return TravelExperienceCard(
                    imagePath: (popularTours.images != null &&
                            popularTours.images!.isNotEmpty)
                        ? popularTours.images!
                        : AppSvgs.logoIcon,
                    category: popularTours.travelCategory ?? '',
                    rating: popularTours.averageRating ?? 0.0,
                    reviews: popularTours.numberOfUsersRated ?? 0,
                    title: popularTours.title!,
                    location: popularTours.city ?? '',
                    duration: popularTours.totalDurationDays! < 2
                        ? '${popularTours.totalDurationDays!} Day'
                        : '${popularTours.totalDurationDays!} Days',
                    price: popularTours.price!.toDouble(),
                    width: width * 0.7,
                    id: popularTours.id!,
                  );
                },
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.popularTours.length,
                itemBuilder: (context, index) {
                  final discoverTour = controller.popularTours[index];
                  return TravelExperienceCard(
                    imagePath: (discoverTour.images != null &&
                            discoverTour.images!.isNotEmpty)
                        ? discoverTour.images!
                        : AppSvgs.logoIcon,
                    category: discoverTour.travelCategory ?? '',
                    rating: discoverTour.averageRating ?? 0.0,
                    reviews: discoverTour.numberOfUsersRated ?? 0,
                    title: discoverTour.title!,
                    location: discoverTour.city ?? '',
                    duration: discoverTour.totalDurationDays! < 2
                        ? '${discoverTour.totalDurationDays!} Day'
                        : '${discoverTour.totalDurationDays!} Days',
                    price: discoverTour.price!.toDouble(),
                    width: double.infinity,
                    height: 250,
                    id: discoverTour.id,
                  );
                },
              ),
            )
      : SizedBox();
}

Widget buildDiscoverTourShimmer(double width, HomeController controller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
    child: ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 250,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    ),
  );
}

Widget buildDiscoverTourList(double width, HomeController controller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
    child: ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.discoverTour.length,
      itemBuilder: (context, index) {
        final discoverTour = controller.discoverTour[index];
        return TravelExperienceCard(
          imagePath:
              (discoverTour.images != null && discoverTour.images!.isNotEmpty)
                  ? discoverTour.images!.first
                  : AppSvgs.logoIcon,
          category: discoverTour.travelCategory!,
          rating: discoverTour.averageRating!,
          reviews: discoverTour.numberOfUsersRated!,
          title: discoverTour.title!,
          location: discoverTour.city!,
          duration: discoverTour.totalDurationDays! < 2
              ? '${discoverTour.totalDurationDays!} Day'
              : '${discoverTour.totalDurationDays!} Days',
          price: discoverTour.price!.toDouble(),
          width: double.infinity,
          height: 250,
          id: discoverTour.id,
        );
      },
    ),
  );
}

Widget buildEmptyTour(double height, double width) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
    child: Container(
      width: width,
      // height: height * 0.6,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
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
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              AppImages.dummyPlaceOne,
              width: width,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextPoppins(
                  text: "OOPS! No Tours Found",
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
