import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/home/view/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class DiscoverScreen extends StatelessWidget {
  DiscoverScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        elevation: 3,
        centerTitle: true,
        shadowColor: AppColors.grey.withAlpha((0.3 * 255).round()),
        title: AppTextPoppins(
          text: 'Discover',
          fontSize: AppSizer.fontSize18,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
      ),
      body: Obx(() {
        if (controller.isDiscoverTourLoading.value) {
          return buildDiscoverTourShimmer(width, controller);
        }

        if (controller.discoverTour.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: AppTextPoppins(
                  text: 'New Experiences',
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: height * 0.01),
              buildEmptyTour(height, width),
            ],
          );
        }

        return CustomScrollView(
          controller: controller.discoverScrollController,
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(height: height * 0.02),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: AppTextPoppins(
                  text: 'New Experiences',
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(height: height * 0.04),
            ),

            /// GRID
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index >= controller.discoverTour.length) {
                      return Center(
                        child: buildCardShimmer(
                          width,
                        ),
                      );
                    }

                    final discoverTour = controller.discoverTour[index];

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
                  childCount: controller.discoverTour.length +
                      (controller.isMoreDiscoverTourLoading.value ? 1 : 0),
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: width * 0.02,
                  mainAxisSpacing: width * 0.02,
                  childAspectRatio: 0.56,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
