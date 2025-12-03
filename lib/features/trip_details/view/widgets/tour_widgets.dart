// ignore_for_file: invalid_use_of_protected_member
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
      separatorBuilder: (_, __) => SizedBox(width: width * 0.015),
      itemBuilder: (_, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circular shimmer for category icon
              Container(
                height: 55,
                width: 55,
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

      return ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.01),
        itemBuilder: (_, index) {
          final item = categories[index];

          // Find matching preference by id
          Map<String, String>? matchedPreference;
          if (index != 0) {
            matchedPreference =
                preferenceScreenController.preferences.firstWhere(
              (pref) => pref['id'] == item.id,
              orElse: () => {},
            );
          }

          return GestureDetector(
            onTap: () {
              if (item.name == "All") {
                // Selecting All
                if (!(categories[0].activate ?? false)) {
                  for (int i = 1; i < categories.length; i++) {
                    categories[i].activate = false;
                  }
                  categories[0].activate = true;
                }
              } else {
                // Toggle current category
                item.activate = !(item.activate ?? false);

                // Always unselect "All" when selecting other categories
                categories[0].activate = false;

                // ✅ If no category is selected → auto-select "All"
                bool anySelected =
                    categories.skip(1).any((c) => c.activate == true);

                if (!anySelected) {
                  categories[0].activate = true; // Auto switch to ALL
                }
              }

              controller.categoryModel.refresh();
              controller.getPopularTours();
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
                            : Colors.white
                        : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: Border.all(
                        color: item.activate ?? false
                            ? AppColors.ornageColor
                            : Colors.white),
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
                            child: Image.network(
                              matchedPreference?['icon'] ?? "",
                              color: item.activate ?? false
                                  ? AppColors.ornageColor
                                  : null,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  SvgPicture.asset(
                                AppSvgs.nature,
                                fit: BoxFit.cover,
                              ),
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
          height: width * 0.68,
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
              height: width * 0.74, // match GridView card height
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                scrollDirection: Axis.horizontal,
                itemCount: controller.popularTours.length,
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
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: width * 0.02,
                  mainAxisSpacing: width * 0.02,
                  childAspectRatio: 0.59,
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
              ),
            )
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

Widget buildDiscoverTourList(double width, HomeController controller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
    child: GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.discoverTour.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: width * 0.04,
        mainAxisSpacing: width * 0.02,
        childAspectRatio: 0.58,
      ),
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
