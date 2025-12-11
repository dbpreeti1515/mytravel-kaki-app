import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/notification/controllers/notification_screen_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../navigation/controller/bottom_nav_controller.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());
  final ProfileController currentUser = Get.put(ProfileController());

  final PreferenceScreenController preferenceScreenController =
      Get.put(PreferenceScreenController());

  @override
  Widget build(BuildContext context) {
    final NotificationScreenController notificationScreenController =
        Get.put(NotificationScreenController());
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return RefreshIndicator(
      onRefresh: () async {
        await Future.wait([
          controller.getCategory(),
          controller.getToursDiscover(),
          controller.getPopularTours(),
        ]);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.025),
                Obx(() {
                  final user = currentUser.userData.value;
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.put(NavigationMenuController()).onItemTapped(3);
                            // context.pushNamed(RouteConstants.editProfile);
                          },
                          child: Container(
                            height: width * 0.12,
                            width: width * 0.12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(width * 0.1),
                              border: Border.all(
                                  color: AppColors.primary,
                                  width: width * 0.002),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(width * 0.1),
                              child: CacheImage(
                                image: user?.profilePhoto ?? '',
                                width: width * 0.1,
                                height: width * 0.1,
                                fit: BoxFit.cover,
                                errorWidget: Image.asset(
                                  AppImages.dummyImage,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const AppTextPoppins(
                              text: 'Welcome',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: width * 0.6,
                              child: AppTextPoppins(
                                text: user?.name ?? '',
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFFF9900),
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              context.pushNamed(RouteConstants.notification);
                              await notificationScreenController
                                  .readAllNotifications();
                            },
                            child: Stack(
                              children: [
                                Container(
                                  width: width * 0.11,
                                  height: width * 0.11,
                                  padding: EdgeInsets.all(width * 0.01),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.grey,
                                      width: width * 0.002,
                                    ),
                                  ),
                                  child: SvgPicture.asset(
                                    AppSvgs.notification,
                                    height: width * 0.06,
                                    fit: BoxFit.scaleDown,
                                  ),
                                ),
                                Obx(() {
                                  final hasUnread = notificationScreenController
                                      .notificationList
                                      .any((item) => item.isRead != true);
                                  if (!hasUnread) return const SizedBox();

                                  return Positioned(
                                    right: width * 0.05,
                                    child: Container(
                                      width: width * 0.03,
                                      height: width * 0.03,
                                      decoration: BoxDecoration(
                                        color: AppColors.redColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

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

                const SizedBox(height: 16),

                /// Popular Experiences Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppTextPoppins(
                        text: "Featured Experiences",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(RouteConstants.popularExperience);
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

                /// Popular Experiences List
                Obx(() {
                  return controller.isPopularTourLoading.value
                      ? buildPopularTourShimmer(height, width, controller)
                      : controller.popularTours.isEmpty
                          ? buildEmptyTour(width, height)
                          : buildPopularTourList(height, width, controller);
                }),

                SizedBox(height: height * 0.03),

                /// Newly Discover Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppTextPoppins(
                        text: "New Experiences",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.put(NavigationMenuController()).onItemTapped(1);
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

                /// Discover Tour List
                Obx(() => controller.isDiscoverTourLoading.value
                    ? buildDiscoverTourShimmer(width, controller)
                    : buildDiscoverTourList(width, controller)),

                SizedBox(height: height * 0.05), // Bottom padding
              ],
            ),
          ),
        ),
      ),
    );
  }
}
