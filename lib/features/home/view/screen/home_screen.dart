import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/home/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// Static Top Part
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.025),

                /// App Bar - Welcome & Notification
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppTextPoppins(
                            text: 'Welcome',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          const AppTextPoppins(
                            text: 'Kevin Khoo',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFF9900),
                          ),
                        ],
                      ),
                      InkWell(
                          onTap: () {
                            context.pushNamed(RouteConstants.notification);
                          },
                          child: SvgPicture.asset(AppSvgs.notificationIcon)),
                    ],
                  ),
                ),

                SizedBox(height: height * 0.03),

                /// Search Bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: GestureDetector(
                    onTap: () {
                      context.pushNamed(RouteConstants.searchScreen);
                    },
                    child: Container(
                      height: 48,
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppSvgs.searchIcon, height: 20),
                          SizedBox(width: width * 0.03),
                          const AppTextPoppins(
                            text: 'Search',
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: height * 0.025),

                /// Category Chips
                Obx(() => controller.isCategoryLoading.value
                    ? _buildCategoryShimmer(width)
                    : _buildCategoryList(width)),
              ],
            ),

            const SizedBox(height: 16),

            /// Scrollable Cards
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Horizontal Scroll Section
                    Obx(() => controller.isDiscoverTourLoading.value
                        ? _buildDiscoverTourShimmer(height, width)
                        : _buildDiscoverTourList(height, width)),

                    SizedBox(height: height * 0.03),

                    /// Popular Experiences Header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextPoppins(
                            text: "Popular Experiences",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          AppTextPoppins(
                            text: "See More",
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFFF9900),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.02),

                    /// Vertical Cards
                    Obx(() => controller.isPopularTourLoading.value
                        ? _buildPopularTourShimmer(width)
                        : _buildPopularTourList(width)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryShimmer(double width) {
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

  Widget _buildCategoryList(double width) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: EdgeInsets.only(left: width * 0.05),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => SizedBox(width: width * 0.03),
        itemBuilder: (_, index) {
          final item = controller.categories[index];
          final isSelected = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFFF9900)
                  : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  item['icon']!,
                  height: 18,
                  color: isSelected ? Colors.white : Colors.black,
                ),
                const SizedBox(width: 8),
                AppTextPoppins(
                  text: item['label']!,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDiscoverTourShimmer(double height, double width) {
    return SizedBox(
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
    );
  }

  Widget _buildDiscoverTourList(double height, double width) {
    return controller.discoverTour.isNotEmpty
        ? SizedBox(
            height: height * 0.4,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              scrollDirection: Axis.horizontal,
              itemCount: controller.discoverTour.length,
              separatorBuilder: (_,__)=>SizedBox(width: width*0.04,),
              itemBuilder: (_, index) {
                final discoverTour = controller.discoverTour[index];
                return TravelExperienceCard(
                  imagePath: discoverTour.images!,
                  category: discoverTour.travelCategory!,
                  rating: discoverTour.averageRating!,
                  reviews: discoverTour.numberOfUsersRated!,
                  title: discoverTour.title!,
                  location: discoverTour.city!,
                  duration: discoverTour.totalDurationDays! < 2
                      ? '${discoverTour.totalDurationDays!} Day'
                      : '${discoverTour.totalDurationDays!} Days',
                  price: discoverTour.price!.toDouble(),
                  width: width * 0.7,
                );
              },
            ),
          )
        : SizedBox();
  }

  Widget _buildPopularTourShimmer(double width) {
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

  Widget _buildPopularTourList(double width) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.popularTours.length,
        itemBuilder: (context, index) {
          final popularTour = controller.popularTours[index];
          return TravelExperienceCard(
            imagePath: popularTour.images!,
            category: popularTour.travelCategory!,
            rating: popularTour.averageRating!,
            reviews: popularTour.numberOfUsersRated!,
            title: popularTour.title!,
            location: popularTour.city!,
            duration: popularTour.totalDurationDays! < 2
                ? '${popularTour.totalDurationDays!} Day'
                : '${popularTour.totalDurationDays!} Days',
            price: popularTour.price!.toDouble(),
            width: double.infinity,
            height: 250,
          );
        },
      ),
    );
  }
}