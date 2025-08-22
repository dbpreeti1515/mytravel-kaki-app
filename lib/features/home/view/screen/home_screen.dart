import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../navigation/controller/bottom_nav_controller.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());
  final ProfileController currentUser = Get.put(ProfileController());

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
                          Obx(() {
                            final user = currentUser.userData.value;
                            return AppTextPoppins(
                              text: user!.name ?? '',
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFFF9900),
                              maxLines: 1,
                            );
                          }),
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
                    ? buildCategoryShimmer(width, controller)
                    : buildCategoryList(width, controller)),
              ],
            ),

            const SizedBox(height: 16),

            /// Scrollable Cards
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                          GestureDetector(
                            onTap: () {
                              context
                                  .pushNamed(RouteConstants.popular_experience);
                            },
                            child: AppTextPoppins(
                              text: "See More",
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFFF9900),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.02),

                    /// Horizontal Scroll Section
                    Obx(() {
                      return controller.isPopularTourLoading.value
                          ? buildPopularTourShimmer(height, width, controller)
                          : controller.popularTours.isEmpty
                              ? buildEmptyTour(width, height)
                              : buildPopularTourList(height, width, controller);
                    }),

                    SizedBox(height: height * 0.03),

                    /// Discover New Experience Header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextPoppins(
                            text: "Newly Discover",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.put(NavigationMenuController())
                                  .onItemTapped(1);
                            },
                            child: AppTextPoppins(
                              text: "See More",
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFFF9900),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: height * 0.02),

                    /// Vertical Cards
                    Obx(() => controller.isDiscoverTourLoading.value
                        ? buildDiscoverTourShimmer(width, controller)
                        : buildDiscoverTourList(width, controller)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
