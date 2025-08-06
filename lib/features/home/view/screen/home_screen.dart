import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/home/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/features/notification/controllers/notification_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeController controller = Get.put(HomeController());
  NotificationScreenController notificationScreenController =
      Get.put(NotificationScreenController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final categories = [
      {'icon': AppSvgs.allCategoryIcon, 'label': 'All'},
      {'icon': AppSvgs.luxuryIcon, 'label': 'Luxury'},
      {'icon': AppSvgs.cultureIcon, 'label': 'Culture'},
      {'icon': AppSvgs.adventureIcon, 'label': 'Adventure'},
      {'icon': AppSvgs.natureIcon, 'label': 'Nature'},
      {'icon': AppSvgs.sightseeingIcon, 'label': 'Sightseeing'},
      {'icon': AppSvgs.religiousIcon, 'label': 'Religious'},
    ];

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
                            notificationScreenController
                                .fetchNotifications(context);
                            // context.pushNamed(RouteConstants.notification);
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
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding: EdgeInsets.only(left: width * 0.05),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => SizedBox(width: width * 0.03),
                    itemBuilder: (_, index) {
                      final item = categories[index];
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
                ),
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
                    SizedBox(
                      height: height * 0.4,
                      child: ListView(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                        scrollDirection: Axis.horizontal,
                        children: [
                          TravelExperienceCard(
                            imagePath: AppImages.dummyPlaceOne,
                            category: 'Outdoor Adventures',
                            rating: 4.8,
                            reviews: 550,
                            title: 'Exploring the Wonders of Sri Lanka',
                            location: 'Sri Lanka',
                            duration: '4 Days and 3 Night',
                            price: 700,
                            width: width * 0.7,
                          ),
                          SizedBox(width: width * 0.03),
                          TravelExperienceCard(
                            imagePath: AppImages.dummyPlaceTwo,
                            category: 'Nature',
                            rating: 4.6,
                            reviews: 430,
                            title: 'Alpine European Tour',
                            location: 'Europe',
                            duration: '12 Days',
                            price: 2200,
                            width: width * 0.7,
                          ),
                          SizedBox(width: width * 0.03),
                          TravelExperienceCard(
                            imagePath: AppImages.dummyPlaceThree,
                            category: 'Nature',
                            rating: 4.5,
                            reviews: 800,
                            title: 'Self-Guiding Hiking Tour',
                            location: 'Austria',
                            duration: '1 Week',
                            price: 1500,
                            width: width * 0.7,
                          ),
                          SizedBox(width: width * 0.03),
                          TravelExperienceCard(
                            imagePath: AppImages.dummyPlaceFour,
                            category: 'Outdoor Adventures',
                            rating: 4.6,
                            reviews: 430,
                            title: 'Provence Lavender Tours',
                            location: 'France',
                            duration: '1 Days',
                            price: 60,
                            width: width * 0.7,
                          ),
                        ],
                      ),
                    ),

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
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: TravelExperienceCard(
                        imagePath: AppImages.dummyRafting,
                        category: 'Water Activity',
                        rating: 4.5,
                        reviews: 780,
                        title: 'Guided Kayaking Tour',
                        location: 'New Zealand',
                        duration: '6 Hours',
                        pickup: 'Pickup Available',
                        price: 30,
                        width: double.infinity,
                        height: 250,
                      ),
                    ),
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
