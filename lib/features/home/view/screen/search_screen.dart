import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/text/app_text.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchScreenController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Image.asset(AppImages.auth_bg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),
          Positioned(
            top: height * 0.08,
            left: width * 0.07,
            child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset(AppSvgs.back_icon,
                    colorFilter:
                        ColorFilter.mode(AppColors.white, BlendMode.srcIn))),
          ),
          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: Row(
              children: [
                AppTextPoppins(
                  text: 'Search',
                  fontSize: AppSizer.fontSize24,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                SizedBox(width: width * 0.56),
                GestureDetector(
                    onTap: () {
                      context.pushNamed(RouteConstants.filterTripScreen);
                    },
                    child: Image.asset(AppImages.filter_icon,
                        height: height * 0.045)),
                SizedBox(width: width * 0.03),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    AppTextPoppins(
                      text: "Let's find your next great experience",
                      fontSize: AppSizer.fontSize16,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    AppTextPoppins(
                        text: 'Discover destinations curated for you.',
                        fontSize: AppSizer.fontSize12,
                        color: Colors.black45),
                    const SizedBox(height: 30),

                    // Search field
                    Container(
                      height: 48,
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade500),
                      ),
                      child: TextField(
                        focusNode: controller.searchFocusNode,
                        controller: controller.searchController,
                        onTapAlwaysCalled: true,
                        onTap: () {
                          controller.getSearchCities();
                        },
                        onChanged: (value) {
                          controller.filterDestinations(value);
                        },
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search",
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(Icons.search, color: Colors.black),
                        ),
                      ),
                    ),

                    Obx(() {
                      if (controller.isSearchActive.value &&
                          controller.filteredDestinations.isNotEmpty) {
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.filteredDestinations.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              minTileHeight: width * .05,
                              title:
                                  Text(controller.filteredDestinations[index]),
                              leading: const Icon(Icons.location_on),
                              onTap: () {
                                controller.searchController.text =
                                    controller.filteredDestinations[index];
                                controller.isSearchActive.value = false;
                                controller.searchFocusNode.unfocus();
                              },
                            );
                          },
                        );
                      }
                      return const SizedBox.shrink();
                    }),

                    SizedBox(height: AppRes.height * 0.02),

                    // Rest of your original UI
                    Row(
                      children: [
                        Image.asset(AppImages.map_icon, height: height * 0.051),
                        AppTextPoppins(
                          text: 'Top Picks for 2025!',
                          fontSize: AppSizer.fontSize16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                    SizedBox(height: AppRes.height * 0.02),

                    Obx(() {
                      if (controller.isLoadingTopPicks.value) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (controller.topPicks.isEmpty) {
                        return const Center(child: Text("No top picks found."));
                      }
                      // Wrap GridView in SizedBox and shrinkWrap
                      return SizedBox(
                        height: 300, // Adjust height as needed
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(12),
                          itemCount: controller.topPicks.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            // crossAxisSpacing: 10,
                            // mainAxisSpacing: 10,
                            // childAspectRatio: 0.85,
                          ),
                          itemBuilder: (context, index) {
                            final pick = controller.topPicks[index];
                            return TopPickCard(
                              name: pick.name ?? '',
                              imageUrl: pick.image ?? '',
                              bookingCount: pick.bookingCount ?? 0,
                            );
                          },
                        ),
                      );
                    }),
                    SizedBox(height: AppRes.height * 0.02),

                    Card(
                      elevation: 1,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04, vertical: height * 0.02),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            AppTextPoppins(
                                text: 'When',
                                fontSize: AppSizer.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w500),
                            AppTextPoppins(
                                text: 'Date',
                                fontSize: AppSizer.fontSize12,
                                color: Colors.black,
                                fontWeight: FontWeight.w500),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: AppRes.height * 0.02),

                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02, vertical: height * 0.02),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: controller.clearSearch,
                            child: AppTextPoppins(
                                text: 'Clear All',
                                fontSize: AppSizer.fontSize14,
                                color: Colors.black,
                                fontWeight: FontWeight.w500),
                          ),
                          CustomeButton(
                            text: "Search",
                            onPressed: () {
                              context
                                  .pushNamed(RouteConstants.filterTripScreen);
                            },
                            textSize: AppSizer.fontSize14,
                            borderColor: AppColors.primary,
                            textColour: AppColors.primary,
                            colour: Colors.white,
                            buttonHeight: height * 0.01,
                            buttonWidth: width * 0.05,
                            horizontalPadding: width * 0.04,
                            verticalPadding: height * 0.01,
                            borderRadius: 15,
                            borderWidth: 1,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

//   Widget _placeCard(String image, String name, double height, double width,
//       {bool topLeft = false,
//       bool topRight = false,
//       bool bottomLeft = false,
//       bool bottomRight = false}) {
//     return Expanded(
//       child: ClipRRect(
//         borderRadius: BorderRadius.only(
//           topLeft: topLeft ? Radius.circular(width * .05) : Radius.zero,
//           topRight: topRight ? Radius.circular(width * .05) : Radius.zero,
//           bottomLeft: bottomLeft ? Radius.circular(width * .05) : Radius.zero,
//           bottomRight: bottomRight ? Radius.circular(width * .05) : Radius.zero,
//         ),
//         child: Stack(
//           children: [
//             Image.asset(image, height: height * 0.106),
//             Positioned(
//               bottom: 2,
//               left: width * 0.02,
//               child: AppTextPoppins(
//                   text: name,
//                   fontSize: AppSizer.fontSize12,
//                   color: Colors.white,
//                   fontWeight: FontWeight.w500),
//             )
//           ],
//         ),
//       ),
//     );
//   }
}

class TopPickCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final int? bookingCount;

  const TopPickCard({
    super.key,
    required this.name,
    required this.imageUrl,
    this.bookingCount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.image_not_supported)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                // if (bookingCount > 0)
                //   Text(
                //     "$bookingCount bookings",
                //     style: TextStyle(
                //       fontSize: 13,
                //       color: Colors.grey[600],
                //     ),
                //   ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
