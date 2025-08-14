import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/filter_controller.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/text/app_text.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SearchScreenController());
    final filterController = Get.put(FilterTripController());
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

                    Obx(() {
                      if (controller.hideIntroAndTopPicks.value) {
                        return SizedBox.shrink(); // Hide
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextPoppins(
                            text: "Let's find your next great experience",
                            fontSize: AppSizer.fontSize16,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                          AppTextPoppins(
                            text: 'Discover destinations curated for you.',
                            fontSize: AppSizer.fontSize12,
                            color: Colors.black45,
                          ),
                        ],
                      );
                    }),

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
                    Obx(() {
                      if (!controller.showTopPicks.value ||
                          controller.hideIntroAndTopPicks.value) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(AppImages.map_icon,
                                  height: height * 0.051),
                              AppTextPoppins(
                                text: 'Top Picks for 2025!',
                                fontSize: AppSizer.fontSize16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          SizedBox(height: AppRes.height * 0.02),

// Inside your widget:
                          Obx(() {
                            if (controller.isLoadingTopPicks.value) {
                              // Shimmer loading placeholder for 2x3 grid
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      _shimmerCard(height, width,
                                          topLeft: true),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _shimmerCard(height, width),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _shimmerCard(height, width,
                                          topRight: true),
                                    ],
                                  ),
                                  SizedBox(height: AppRes.height * 0.005),
                                  Row(
                                    children: [
                                      _shimmerCard(height, width,
                                          bottomLeft: true),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _shimmerCard(height, width),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _shimmerCard(height, width,
                                          bottomRight: true),
                                    ],
                                  ),
                                ],
                              );
                            }

                            if (controller.topPicks.isEmpty) {
                              return const Center(
                                  child: Text("No locations found"));
                            }

                            final items = controller.topPicks.take(6).toList();

                            return Column(
                              children: [
                                Row(
                                  children: [
                                    _placeCard(items[0].image, items[0].name,
                                        height, width,
                                        topLeft: true),
                                    SizedBox(width: AppRes.height * 0.005),
                                    _placeCard(items[1].image, items[1].name,
                                        height, width),
                                    SizedBox(width: AppRes.height * 0.005),
                                    _placeCard(items[2].image, items[2].name,
                                        height, width,
                                        topRight: true),
                                  ],
                                ),
                                SizedBox(height: AppRes.height * 0.005),
                                Row(
                                  children: [
                                    _placeCard(items[3].image, items[3].name,
                                        height, width,
                                        bottomLeft: true),
                                    SizedBox(width: AppRes.height * 0.005),
                                    _placeCard(items[4].image, items[4].name,
                                        height, width),
                                    SizedBox(width: AppRes.height * 0.005),
                                    _placeCard(items[5].image, items[5].name,
                                        height, width,
                                        bottomRight: true),
                                  ],
                                ),
                              ],
                            );
                          }),
                        ],
                      );
                    }),

                    SizedBox(height: AppRes.height * 0.02),

                    Obx(() {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.showCalendar.value =
                                  !controller.showCalendar.value;
                            },
                            child: Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              child: ListTile(
                                leading: const Icon(Icons.calendar_today,
                                    color: Colors.orange),
                                title: Text(
                                  controller.selectedDate.value == null
                                      ? "Date"
                                      : "${controller.selectedDate.value!.day.toString().padLeft(2, '0')}/"
                                          "${controller.selectedDate.value!.month.toString().padLeft(2, '0')}/"
                                          "${controller.selectedDate.value!.year}",
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                                trailing: const Icon(Icons.expand_more),
                              ),
                            ),
                          ),

                          // Inline Calendar
                          if (controller.showCalendar.value)
                            CalendarDatePicker(
                              initialDate: controller.selectedDate.value ??
                                  DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now()
                                  .add(const Duration(days: 365 * 5)),
                              onDateChanged: (date) {
                                controller.selectedDate.value = date;
                                controller.showCalendar.value = false;
                                controller.hideIntroAndTopPicks.value = true;

                                /// Load experiences (your API call can be triggered here)
                                controller.loadExperiencesForDate(date);
                              },
                            ),
                        ],
                      );
                    }),
                    SizedBox(height: AppRes.height * 0.02),
                    // here we can shows an list of na data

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
                              filterController.getFilteredTours({});
                              // context
                              //     .pushNamed(RouteConstants.filterTripScreen);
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
                    Obx(() {
                      if (filterController.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (filterController.filteredTours.isEmpty) {
                        return const Center(child: Text("No tours found"));
                      }

                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppTextPoppins(
                                  text: "Available Experiences",
                                  fontSize: AppSizer.fontSize12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                AppTextPoppins(
                                  text: "view all ",
                                  fontSize: AppSizer.fontSize12,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filterController.filteredTours.length,
                              itemBuilder: (context, index) {
                                final tour =
                                    filterController.filteredTours[index];
                                return TravelExperienceCard(
                                  imagePath: tour.images ?? "",
                                  category: tour.travelCategory ?? "",
                                  rating: tour.averageRating ?? 0,
                                  reviews: tour.numberOfUsersRated ?? 0,
                                  title: tour.title ?? "",
                                  location: tour.city ?? "",
                                  duration: "",
                                  price: tour.price?.toDouble() ?? 0,
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    }),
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
  // return Expanded(
  //   child: ClipRRect(
  //     borderRadius: BorderRadius.only(
  //       topLeft: topLeft ? Radius.circular(width * .05) : Radius.zero,
  //       topRight: topRight ? Radius.circular(width * .05) : Radius.zero,
  //       bottomLeft: bottomLeft ? Radius.circular(width * .05) : Radius.zero,
  //       bottomRight: bottomRight ? Radius.circular(width * .05) : Radius.zero,
  //     ),
  // child: Stack(
  //   children: [
  //     Image.asset(image, height: height * 0.106),
  // Positioned(
  //   bottom: 2,
  //   left: width * 0.02,
  //   child: AppTextPoppins(
  //       text: name,
  //       fontSize: AppSizer.fontSize12,
  //       color: Colors.white,
  //       fontWeight: FontWeight.w500),
  // )
  // ],
  // ),
  //   ),
  // );
//   }
}

// class TopPickCard extends StatelessWidget {
//   final String name;
//   final String imageUrl;
//   final int? bookingCount;

//   const TopPickCard({
//     super.key,
//     required this.name,
//     required this.imageUrl,
//     this.bookingCount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     var mq = MediaQuery.of(context).size;
//     return Container(
//       decoration: BoxDecoration(
//           border: Border.all(width: mq.width * .0005, color: AppColors.black)),
//       child: Stack(
//         children: [
//           Image.network(imageUrl, height: mq.height * 0.106),
//           Positioned(
//             bottom: 2,
//             left: mq.width * 0.02,
//             child: AppTextPoppins(
//                 text: name,
//                 fontSize: AppSizer.fontSize12,
//                 color: AppColors.black.withAlpha((.5 * 255).round()),
//                 fontWeight: FontWeight.w600),
//           )
//         ],
//       ),
//     );
//   }
// }

Widget _placeCard(String? imageUrl, String? name, double height, double width,
    {bool topLeft = false,
    bool topRight = false,
    bool bottomLeft = false,
    bool bottomRight = false}) {
  return Expanded(
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: topLeft ? Radius.circular(width * .05) : Radius.zero,
        topRight: topRight ? Radius.circular(width * .05) : Radius.zero,
        bottomLeft: bottomLeft ? Radius.circular(width * .05) : Radius.zero,
        bottomRight: bottomRight ? Radius.circular(width * .05) : Radius.zero,
      ),
      child: Stack(
        children: [
          imageUrl != null && imageUrl.isNotEmpty
              ? Image.network(
                  imageUrl,
                  height: height * 0.106,
                  width: double.infinity,
                  fit: BoxFit.cover,
                )
              : Container(
                  height: height * 0.106,
                  color: Colors.grey.shade300,
                ),
          Positioned(
            bottom: 2,
            left: width * 0.02,
            child: AppTextPoppins(
              text: name ?? "",
              fontSize: AppSizer.fontSize12,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _shimmerCard(double height, double width,
    {bool topLeft = false,
    bool topRight = false,
    bool bottomLeft = false,
    bool bottomRight = false}) {
  return Expanded(
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: topLeft ? Radius.circular(width * .05) : Radius.zero,
        topRight: topRight ? Radius.circular(width * .05) : Radius.zero,
        bottomLeft: bottomLeft ? Radius.circular(width * .05) : Radius.zero,
        bottomRight: bottomRight ? Radius.circular(width * .05) : Radius.zero,
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: height * 0.106,
          color: Colors.white,
        ),
      ),
    ),
  );
}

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
        // context.pushNamed(RouteConstants.tripDetailScreen, extra: id ?? "");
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
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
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
