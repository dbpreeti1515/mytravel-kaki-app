// ignore_for_file: invalid_use_of_protected_member
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../home/controller/home_controller.dart';
import '../../../home/view/widgets/travel_experience_card.dart';

Widget buildCategoryShimmer(double width, HomeController controller) {
  return SizedBox(
    height: 85,
    child: ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: width * 0.02),
      scrollDirection: Axis.horizontal,
      itemCount: 6, // number of shimmer items
      physics: const BouncingScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(width: width * 0.025),
      itemBuilder: (_, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circular shimmer for category icon
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                ),
              ),
              const SizedBox(height: 6),
              // Rectangular shimmer for category text
              Container(
                height: 12,
                width: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

Widget buildCategoryList(double width, HomeController controller) {
  final preferenceScreenController = Get.find<PreferenceScreenController>();

  return SizedBox(
    height: 85,
    child: Obx(() {
      final categories = controller.categoryModel.value;
      final preferences = preferenceScreenController.preferences;

      // 🔥 Prevent building until preferences loaded
      if (preferences.isEmpty) {
        return const SizedBox(height: 85);
      }

      return ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.01),
        itemBuilder: (_, index) {
          final item = categories[index];

          // Safely find matching preference
          Map<String, String>? matchedPreference;

          if (index != 0) {
            try {
              matchedPreference = preferences.firstWhere(
                (pref) => pref['id'] == item.id,
              );
            } catch (e) {
              matchedPreference = null;
            }
          }

          final iconUrl = matchedPreference?['icon'];

          return GestureDetector(
            onTap: () {
              if (item.name == "All") {
                if (!(categories[0].activate ?? false)) {
                  for (int i = 1; i < categories.length; i++) {
                    categories[i].activate = false;
                  }
                  categories[0].activate = true;
                }
              } else {
                item.activate = !(item.activate ?? false);
                categories[0].activate = false;

                bool anySelected =
                    categories.skip(1).any((c) => c.activate == true);

                if (!anySelected) {
                  categories[0].activate = true;
                }
              }

              controller.categoryModel.refresh();
              controller.getPopularTours(isInitial: true);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item.activate ?? false
                        ? index == 0
                            ? AppColors.ornageColor
                            : AppColors.containerFill
                        : Colors.white,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 3,
                        offset: Offset(0, 2),
                      ),
                    ],
                    border: Border.all(
                      width: 2,
                      color: item.activate ?? false
                          ? AppColors.ornageColor
                          : Colors.white,
                    ),
                  ),
                  child: ClipOval(
                    child: index == 0
                        ? SvgPicture.asset(
                            AppSvgs.allCategoryIcon,
                            fit: BoxFit.scaleDown,
                            colorFilter: ColorFilter.mode(
                              item.activate ?? false
                                  ? Colors.white
                                  : Colors.black,
                              BlendMode.srcIn,
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: iconUrl != null && iconUrl.isNotEmpty
                                ? Image.network(
                                    iconUrl,
                                    fit: BoxFit.contain,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      }
                                      return const SizedBox();
                                    },
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            SvgPicture.asset(
                                      AppSvgs.nature,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : SvgPicture.asset(
                                    AppSvgs.nature,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: 65,
                  child: AppTextPoppins(
                    text: item.name ?? "Unknown",
                    fontSize: 11,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w500,
                    color: item.activate ?? false
                        ? const Color(0xFFFF9900)
                        : Colors.black,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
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
          height: width * 0.8,
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            itemBuilder: (_, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: Container(
                  width: width * 0.44,
                  margin: EdgeInsets.only(right: width * 0.04),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha((0.05 * 255).round()),
                        blurRadius: 12,
                        offset: const Offset(0, 8),
                      ),
                    ],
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
              height: width * 0.8,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                scrollDirection: Axis.horizontal,
                itemCount: min(3, controller.popularTours.length),
                separatorBuilder: (_, __) => SizedBox(width: width * 0.04),
                itemBuilder: (_, index) {
                  final popularTours = controller.popularTours[index];
                  return SizedBox(
                    width: width * 0.44, // match GridView card width
                    child: TravelExperienceCard(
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
                      price: popularTours.discountedPrice!.toDouble() == 0.0
                          ? popularTours.price!.toDouble()
                          : popularTours.discountedPrice!.toDouble(),
                      id: popularTours.id!,
                    ),
                  );
                },
              ),
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.01),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: width * 0.02,
                  mainAxisSpacing: width * 0.02,
                  childAspectRatio: 0.57,
                ),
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
                    id: discoverTour.id,
                  );
                },
              ))
      : SizedBox();
}

Widget buildDiscoverTourShimmer(double width, HomeController controller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
    child: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: width * 0.04,
        mainAxisSpacing: width * 0.02,
        childAspectRatio: 0.58,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 2,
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

Widget buildCardShimmer(double width) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.01),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 250,
        width: width,
        margin: const EdgeInsets.only(bottom: 1),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

Widget buildDiscoverTourList(double width, HomeController controller) {
  final items = controller.discoverTour.take(4).toList();

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
    child: GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: min(3, items.length),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: width * 0.02,
        mainAxisSpacing: width * 0.02,
        childAspectRatio: 0.56,
      ),
      itemBuilder: (context, index) {
        final discoverTour = items[index];
        return TravelExperienceCard(
          imagePath: discoverTour.images?.isNotEmpty == true
              ? discoverTour.images!.first
              : AppSvgs.logoIcon,
          category: discoverTour.travelCategory!,
          rating: discoverTour.averageRating!,
          reviews: discoverTour.numberOfUsersRated!,
          title: discoverTour.title!,
          location: discoverTour.city!,
          duration: discoverTour.totalDurationDays! < 2
              ? '${discoverTour.totalDurationDays} Day'
              : '${discoverTour.totalDurationDays} Days',
          price: discoverTour.price!.toDouble(),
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
