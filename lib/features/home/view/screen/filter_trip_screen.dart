import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/preference_screen_controller.dart';
import 'package:my_travel_kaki_app/features/home/controller/search_screen_controller.dart';
import 'package:my_travel_kaki_app/utils/components/appbar/app_appbar.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../controller/filter_controller.dart';
import '../widgets/budget_slider.dart';

class FilterTripScreen extends StatelessWidget {
  FilterTripScreen({super.key});

  final FilterTripController controller = Get.put(FilterTripController());
  final PreferenceScreenController preferenceScreenController =
      Get.put(PreferenceScreenController());
  final SearchScreenController searchScreenController =
      Get.put(SearchScreenController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Filter Trip',
            onBack: () {
              context.pop();
            },
          )),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextPoppins(
              text: "Sort By",
              fontSize: AppSizer.fontSize18,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),
            // Wrap to display the preferences
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: controller.pricesPref.map((preference) {
                return Obx(() {
                  bool isSelected = controller.selectedPricesPref
                      .contains(preference['title']);
                  return GestureDetector(
                    onTap: () {
                      controller.togglepricesPref(preference['title']!);
                    },
                    child: Container(
                      padding: EdgeInsets.all(width * 0.02),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.containerFill
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.containerLightGreyBorder,
                          width: 1,
                        ),
                      ),
                      child: AppTextInter(
                        text: preference['title']!,
                        color: Colors.black,
                        fontSize: AppSizer.fontSize12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                });
              }).toList(),
            ),
            SizedBox(height: height * 0.02),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            SizedBox(height: height * 0.02),
            // Budget Range Section
            AppTextPoppins(
              text: "Budget Range",
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),
            buildRangeSection(
              context,
              controller.rangeValues,
              controller.minController,
              controller.maxController,
              unit: "RM",
              minRange: 0,
              maxRange: 8500,
            ),
            SizedBox(height: height * 0.02),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            SizedBox(height: height * 0.02),
            AppTextPoppins(
              text: "Experience Theme",
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:
                  preferenceScreenController.preferences.map((preference) {
                return Obx(() {
                  // Ensure IDs and titles are accessed correctly
                  final String categoryId =
                      preference['_id'] ?? preference['id'] ?? '';
                  final String categoryTitle = preference['title'] ?? '';
                  final String? iconPath = preference['icon'];
                  final bool isSelected =
                      controller.selectedPreferences.contains(categoryId);

                  return GestureDetector(
                    onTap: () {
                      if (categoryId.isNotEmpty) {
                        controller.togglePreference(categoryId);
                      } else {
                        log("⚠️ Missing category ID for: $categoryTitle");
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(width * 0.02),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.containerFill
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.containerLightGreyBorder,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildPreferenceIcon(iconPath, height, isSelected),
                          SizedBox(width: width * 0.015),
                          AppTextInter(
                            text: categoryTitle,
                            color: Colors.black,
                            fontSize: AppSizer.fontSize12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  );
                });
              }).toList(),
            ),

            SizedBox(height: height * 0.02),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            SizedBox(height: height * 0.02),

            //locations

            AppTextPoppins(
              text: "Location",
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),

            Container(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade500),
              ),
              child: TextField(
                focusNode: searchScreenController.searchFocusNode,
                controller: searchScreenController.searchController,
                onTapAlwaysCalled: true,
                onTap: () {
                  searchScreenController.getSearchCities();
                },
                onChanged: (value) {
                  searchScreenController.filterDestinations(value);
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
              if (searchScreenController.isSearchActive.value &&
                  searchScreenController.filteredDestinations.isNotEmpty) {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: searchScreenController.filteredDestinations.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      minTileHeight: width * .05,
                      title: Text(
                          searchScreenController.filteredDestinations[index]),
                      leading: const Icon(Icons.location_on),
                      onTap: () {
                        searchScreenController.searchController.text =
                            searchScreenController.filteredDestinations[index];
                        searchScreenController.isSearchActive.value = false;
                        searchScreenController.searchFocusNode.unfocus();
                      },
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            }),

            SizedBox(height: height * 0.02),
            // Divider(
            //   thickness: 1,
            //   color: Colors.grey.shade300,
            // ),
            // SizedBox(height: height * 0.02),

            //locations

            // AppTextPoppins(
            //   text: "Rating",
            //   fontSize: AppSizer.fontSize16,
            //   fontWeight: FontWeight.w600,
            //   color: AppColors.black,
            // ),
            // SizedBox(height: height * 0.01),

            // Wrap(
            //   spacing: 10, // Horizontal spacing between items
            //   runSpacing: 10, // Vertical spacing between rows
            //   children: controller.ratePref.map((preference) {
            //     return Obx(() {
            //       bool isSelected =
            //           controller.selectedRatePref.contains(preference['title']);
            //       return GestureDetector(
            //         onTap: () {
            //           controller.toggleRatePref(preference['title']!);
            //         },
            //         child: Container(
            //           padding: EdgeInsets.all(width * 0.02),
            //           decoration: BoxDecoration(
            //             color: isSelected
            //                 ? AppColors.containerFill
            //                 : Colors.transparent,
            //             borderRadius: BorderRadius.circular(15),
            //             border: Border.all(
            //               color: isSelected
            //                   ? AppColors.primary
            //                   : AppColors.containerLightGreyBorder,
            //               width: 1,
            //             ),
            //           ),
            //           child: Row(
            //             mainAxisSize: MainAxisSize.min,
            //             children: [
            //               SvgPicture.asset(
            //                 isSelected
            //                     ? AppSvgs.rateIconUnfill
            //                     : AppSvgs.rateIconUnfill,
            //                 height: height * 0.03,
            //               ),
            //               SizedBox(width: width * 0.015),
            //               AppTextInter(
            //                 text: preference['title']!,
            //                 color: Colors.black,
            //                 fontSize: AppSizer.fontSize12,
            //                 fontWeight: FontWeight.w500,
            //               ),
            //             ],
            //           ),
            //         ),
            //       );
            //     });
            //   }).toList(),
            // ),

            SizedBox(height: height * 0.02),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.shelterBlack.withAlpha((.2 * 255).round()),
                blurRadius: 10,
                offset: const Offset(0, 1),
              ),
            ],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(width * 0.05),
              topRight: Radius.circular(width * 0.05),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.04, vertical: height * 0.01),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => controller.clearFilters(),
                  child: AppTextPoppins(
                      text: 'Clear All',
                      fontSize: AppSizer.fontSize14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                ),
                CustomeButton(
                  text: "Tours Found",
                  onPressed: () {
                    context.pop();
                    controller.getFilteredTours({});
                  },
                  textSize: AppSizer.fontSize14,
                  borderColor: AppColors.primary,
                  textColour: AppColors.white,
                  colour: AppColors.primary,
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
        ),
      ),
    );
  }

  Widget _buildPreferenceIcon(
      String? iconPath, double height, bool isSelected) {
    if (iconPath == null || iconPath.isEmpty) {
      return SvgPicture.asset(
        AppSvgs.nature,
        height: height * 0.03,
        fit: BoxFit.scaleDown,
      );
    }

    if (iconPath.endsWith('.svg')) {
      return SvgPicture.asset(
        iconPath,
        height: height * 0.03,
        colorFilter: ColorFilter.mode(
          isSelected ? AppColors.primary : Colors.black,
          BlendMode.srcIn,
        ),
      );
    } else if (iconPath.startsWith('http') || iconPath.startsWith('https')) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Image.network(
          iconPath,
          height: height * 0.03,
          width: height * 0.03,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => SvgPicture.asset(
            AppSvgs.nature,
            height: height * 0.03,
            fit: BoxFit.scaleDown,
          ),
        ),
      );
    } else {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Image.asset(
          iconPath,
          height: height * 0.03,
          width: height * 0.03,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => SvgPicture.asset(
            AppSvgs.nature,
            height: height * 0.03,
            fit: BoxFit.scaleDown,
          ),
        ),
      );
    }
  }
}
