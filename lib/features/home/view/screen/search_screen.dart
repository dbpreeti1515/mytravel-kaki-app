import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/controller/filter_controller.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/view/widgets/available_experience_card.dart';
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

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.clearSearch();
          filterController.clearFilters();
          controller.selectedDate.value = null;
          controller.showTopPicks.value = true;
          controller.hideIntroAndTopPicks.value = false;
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            Image.asset(AppImages.authBg,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity),
            Positioned(
              top: height * 0.08,
              left: width * 0.07,
              child: GestureDetector(
                  onTap: () {
                    context.pop();
                    controller.clearSearch();
                    controller.selectedDate.value = null;
                  },
                  child: SvgPicture.asset(AppSvgs.backIcon,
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
                    color: AppColors.white,
                  ),
                  SizedBox(width: width * 0.56),
                  GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.filterTripScreen);
                      },
                      child: SvgPicture.asset(AppSvgs.filterIcon,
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
                  controller: filterController.scrollController,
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
                                title: Text(
                                    controller.filteredDestinations[index]),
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
                                SvgPicture.asset(
                                  AppSvgs.mapIcon,
                                ),
                                SizedBox(
                                  width: width * .025,
                                ),
                                AppTextPoppins(
                                  text: 'Top Picks in Last 6 Months!',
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

                              final items =
                                  controller.topPicks.take(6).toList();

                              String? getImage(int index) =>
                                  index < items.length
                                      ? items[index].image
                                      : null;
                              String? getName(int index) =>
                                  index < items.length ? items[index].name : "";

                              void handlePlaceTap(int index) {
                                final name = getName(index);
                                if (name != null && name.isNotEmpty) {
                                  controller.searchController.text = name;
                                  controller.hideIntroAndTopPicks.value = true;
                                  filterController.getFilteredTours({});
                                }
                              }

                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      _placeCard(
                                          getImage(0),
                                          getName(0),
                                          onTap: () => handlePlaceTap(0),
                                          height,
                                          width,
                                          topLeft: true),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _placeCard(
                                          getImage(1),
                                          getName(1),
                                          onTap: () => handlePlaceTap(1),
                                          height,
                                          width),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _placeCard(
                                          getImage(2),
                                          getName(2),
                                          onTap: () => handlePlaceTap(2),
                                          height,
                                          width,
                                          topRight: true),
                                    ],
                                  ),
                                  SizedBox(height: AppRes.height * 0.005),
                                  Row(
                                    children: [
                                      _placeCard(
                                          getImage(3),
                                          getName(3),
                                          onTap: () => handlePlaceTap(3),
                                          height,
                                          width,
                                          bottomLeft: true),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _placeCard(
                                          getImage(4),
                                          getName(4),
                                          onTap: () => handlePlaceTap(4),
                                          height,
                                          width),
                                      SizedBox(width: AppRes.height * 0.005),
                                      _placeCard(
                                          getImage(5),
                                          getName(5),
                                          onTap: () => handlePlaceTap(5),
                                          height,
                                          width,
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
                              Obx(() => Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: Theme.of(context)
                                          .colorScheme
                                          .copyWith(
                                            primary: AppColors.black,
                                            onPrimary: AppColors.ornageColor,
                                            secondary: AppColors.ornageColor,
                                          ),
                                    ),
                                    child: CalendarDatePicker(
                                      initialDate:
                                          controller.selectedDate.value ??
                                              DateTime.now(),
                                      firstDate: DateTime.now(),
                                      lastDate: DateTime.now()
                                          .add(const Duration(days: 365 * 5)),
                                      onDateChanged: (date) {
                                        controller.selectedDate.value = date;
                                        controller.showCalendar.value = false;
                                        controller.hideIntroAndTopPicks.value =
                                            true;
                                        controller.loadExperiencesForDate(date);
                                        filterController.getFilteredTours({});
                                      },
                                    ),
                                  ))
                          ],
                        );
                      }),
                      SizedBox(height: AppRes.height * 0.02),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.02, vertical: height * 0.02),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                controller.clearSearch();
                                controller.selectedDate.value = null;
                                controller.hideIntroAndTopPicks.value = false;
                                controller.showTopPicks.value = true;
                                filterController.clearFilters();
                              },
                              child: AppTextPoppins(
                                  text: 'Clear All',
                                  fontSize: AppSizer.fontSize14,
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w500),
                            ),
                            CustomeButton(
                              text: "Search",
                              onPressed: () {
                                filterController.getFilteredTours({});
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
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        if (filterController.filteredTours.isEmpty) {
                          return const Center(child: Text("No tours found"));
                        }

                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppTextPoppins(
                                  text: "Available Experiences",
                                  fontSize: AppSizer.fontSize16,
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                                InkWell(
                                  onTap: () {
                                    context.pushNamed(
                                        RouteConstants.showSearchTour);
                                  },
                                  child: AppTextPoppins(
                                    text: "View all ",
                                    fontSize: AppSizer.fontSize14,
                                    color: AppColors.shadeBlack,
                                    fontWeight: FontWeight.w600,
                                  ),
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
                                return AvailableExperienceCard(
                                  imagePath: tour.images ?? "",
                                  category: tour.travelCategory ?? "",
                                  rating: tour.averageRating ?? 0,
                                  reviews: tour.numberOfUsersRated ?? 0,
                                  title: tour.title ?? "",
                                  location: tour.city ?? "",
                                  duration: "",
                                  price: tour.discountedPrice!.toDouble() == 0.0
                                      ? tour.price!.toDouble()
                                      : tour.discountedPrice!.toDouble(),
                                  // price: tour.price?.toDouble() ?? 0,
                                  id: tour.sId,
                                );
                              },
                            ),
                            Obx(() {
                              if (filterController.isLoadMore.value) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 10, bottom: 20),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            }),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _placeCard(String? imageUrl, String? name, double height, double width,
    {bool topLeft = false,
    bool topRight = false,
    bool bottomLeft = false,
    bool bottomRight = false,
    Function()? onTap}) {
  return Expanded(
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: topLeft ? Radius.circular(width * .05) : Radius.zero,
        topRight: topRight ? Radius.circular(width * .05) : Radius.zero,
        bottomLeft: bottomLeft ? Radius.circular(width * .05) : Radius.zero,
        bottomRight: bottomRight ? Radius.circular(width * .05) : Radius.zero,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: onTap,
        child: Stack(
          children: [
            imageUrl != null && imageUrl.isNotEmpty
                ? CacheImage(
                    image: imageUrl,
                    isNetworkImage: true,
                    height: height * 0.106,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorWidget: Image.asset(
                      AppImages.topPickError,
                      fit: BoxFit.cover,
                    ),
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
