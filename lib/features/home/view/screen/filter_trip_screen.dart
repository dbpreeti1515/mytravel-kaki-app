// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:my_travel_kaki_app/features/booking_history/controller/booking_detils_controller.dart';
// import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_text.dart';
//
// import '../../../../utils/constants/app_svgs.dart';
// import '../../../../utils/constants/routers.dart';
// import '../../controller/filter_controller.dart';
// import '../../widgets/budget_slider.dart';
//
// class FilterTripScreen extends StatelessWidget {
//   FilterTripScreen({
//     super.key,
//   });
//
//   final preferences = [
//     {"title": "Nature", "icon": AppSvgs.nature},
//     {"title": "Adventure", "icon": AppSvgs.adventure},
//     {"title": "Culture", "icon": AppSvgs.culture},
//     {"title": "Sightseeing", "icon": AppSvgs.sightseeing},
//     {"title": "Luxury", "icon": AppSvgs.luxury},
//     {"title": "Religious", "icon": AppSvgs.religious}
//   ];
//
//   FilterTripController controller = Get.put(FilterTripController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     double minAge = 0;
//     double maxAge = 8500;
//     TextEditingController minController = TextEditingController(text: minAge.toString());
//     TextEditingController maxController = TextEditingController(text: maxAge.toString());
//
//     Rx<RangeValues> rangeValues = Rx<RangeValues>(RangeValues(minAge, maxAge));
//
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             AppTextPoppins(
//               text: "Filter Trip",
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//             Container()
//           ],
//         ),
//       ),
//
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: Column(
//
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             AppTextPoppins(
//               text: "Budget Range",
//               fontSize: AppSizer.fontSize18,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//             SizedBox(height: height * 0.01,),
//
//             buildRangeSection(
//               context,
//               rangeValues,
//               minController,
//               maxController,
//               unit: "\$",
//               minRange: 0,
//               maxRange: 8500,
//             ),
//
//             SizedBox(height: height * 0.02,),
//
//             Divider(
//               thickness: 1,
//               color: Colors.grey.shade300,
//             ),
//
//             SizedBox(height: height * 0.02,),
//
//             AppTextPoppins(
//               text: "Experience Theme",
//               fontSize: AppSizer.fontSize18,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//             SizedBox(height: height * 0.01,),
//
//             Expanded(
//               child: GridView.builder(
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                 ),
//                 itemCount: preferences.length,
//                 itemBuilder: (context, index) {
//                   var preference = preferences[index];
//                   return Obx(() {
//                     bool isSelected = controller.selectedPreferences.contains(preference['title']);
//                     return GestureDetector(
//                       onTap: () {
//                         controller.togglePreference(preference['title']!);
//                       },
//                       child: Container(
//                         padding: EdgeInsets.all(width * 0.03),
//                         decoration: BoxDecoration(
//                           color: isSelected ? AppColors.containerFill : Colors.transparent,
//                           borderRadius: BorderRadius.circular(15),
//                           border: Border.all(
//                             color: isSelected ? AppColors.primary : AppColors.containerLightGreyBorder,
//                             width: 1,
//                           ),
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             SvgPicture.asset(
//                               preference['icon']!,
//                               height: height*0.06,
//                               // color: isSelected ? Colors.white : Colors.black,
//                             ),
//                             SizedBox(height: height*0.015),
//                             AppTextInter(
//                               text : preference['title']!,
//                               color: Colors.black,
//                               fontSize: AppSizer.fontSize12,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   });
//                 },
//               ),
//             ),
//
//
//           ],
//
//
//         ),
//       ),
//     );
//   }
// }

///working with range slider and grid preference
library;

// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
//
// import '../../controller/filter_controller.dart';
// import '../../widgets/budget_slider.dart';
//
// class FilterTripScreen extends StatelessWidget {
//   FilterTripScreen({super.key});
//
//   final preferences = [
//     {"title": "Nature", "icon": AppSvgs.nature},
//     {"title": "Adventure", "icon": AppSvgs.adventure},
//     {"title": "Culture", "icon": AppSvgs.culture},
//     {"title": "Sightseeing", "icon": AppSvgs.sightseeing},
//     {"title": "Luxury", "icon": AppSvgs.luxury},
//     {"title": "Religious", "icon": AppSvgs.religious}
//   ];
//
//   final FilterTripController controller = Get.put(FilterTripController());
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     double minAge = 0;
//     double maxAge = 8500;
//     TextEditingController minController =
//         TextEditingController(text: minAge.toString());
//     TextEditingController maxController =
//         TextEditingController(text: maxAge.toString());
//
//     Rx<RangeValues> rangeValues = Rx<RangeValues>(RangeValues(minAge, maxAge));
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             AppTextPoppins(
//               text: "Filter Trip",
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//           ],
//         ),
//         leading: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12),
//           child: IconButton(
//             onPressed: () => Navigator.pop(context),
//             icon: Icon(
//               Icons.arrow_back,
//               color: AppColors.black,
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: width * 0.05),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Budget Range Section
//             AppTextPoppins(
//               text: "Budget Range",
//               fontSize: AppSizer.fontSize16,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//             SizedBox(height: height * 0.01),
//             buildRangeSection(
//               context,
//               rangeValues,
//               minController,
//               maxController,
//               unit: "\$",
//               minRange: 0,
//               maxRange: 8500,
//             ),
//             SizedBox(height: height * 0.02),
//             Divider(
//               thickness: 1,
//               color: Colors.grey.shade300,
//             ),
//             SizedBox(height: height * 0.02),
//             // Experience Theme Section
//             AppTextPoppins(
//               text: "Experience Theme",
//               fontSize: AppSizer.fontSize18,
//               fontWeight: FontWeight.w600,
//               color: AppColors.black,
//             ),
//             SizedBox(height: height * 0.01),
//             // Grid view to display the preferences
//             GridView.builder(
//               shrinkWrap: true, // Prevents grid from taking too much space
//               physics:
//                   NeverScrollableScrollPhysics(), // Disables scrolling for this grid
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 10,
//               ),
//               itemCount: preferences.length,
//               itemBuilder: (context, index) {
//                 var preference = preferences[index];
//                 return Obx(() {
//                   bool isSelected = controller.selectedPreferences
//                       .contains(preference['title']);
//                   return GestureDetector(
//                     onTap: () {
//                       controller.togglePreference(preference['title']!);
//                     },
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//                       decoration: BoxDecoration(
//                         color: isSelected
//                             ? AppColors.containerFill
//                             : Colors.transparent,
//                         borderRadius: BorderRadius.circular(15),
//                         border: Border.all(
//                           color: isSelected
//                               ? AppColors.primary
//                               : AppColors.containerLightGreyBorder,
//                           width: 1,
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           SvgPicture.asset(
//                             preference['icon']!,
//                             height: height * 0.04,
//                             // color: isSelected ? Colors.white : Colors.black,
//                           ),
//                           SizedBox(width: width * 0.015),
//                           AppTextInter(
//                             text: preference['title']!,
//                             color: Colors.black,
//                             fontSize: AppSizer.fontSize12,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 });
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

import '../../../../utils/components/buttons/custom_button.dart';
import '../../controller/filter_controller.dart';
import '../../widgets/budget_slider.dart';

class FilterTripScreen extends StatelessWidget {
  FilterTripScreen({super.key});

  final preferences = [
    {"title": "Nature", "icon": AppSvgs.nature},
    {"title": "Adventure", "icon": AppSvgs.adventure},
    {"title": "Culture", "icon": AppSvgs.culture},
    {"title": "Sightseeing", "icon": AppSvgs.sightseeing},
    {"title": "Luxury", "icon": AppSvgs.luxury},
    {"title": "Religious", "icon": AppSvgs.religious}
  ];

  final pricesPref = [
    {
      "title": "Price (Low to High)",
    },
    {
      "title": "Price (High to Low)",
    },
    {
      "title": "Most Reviewed",
    },
  ];
  final ratePref = [
    {
      "title": "1",
    },
    {
      "title": "2",
    },
    {
      "title": "3",
    },
    {
      "title": "4",
    },
    {
      "title": "5",
    },
  ];

  final FilterTripController controller = Get.put(FilterTripController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    double minAge = 0;
    double maxAge = 8500;
    TextEditingController minController =
        TextEditingController(text: minAge.toString());
    TextEditingController maxController =
        TextEditingController(text: maxAge.toString());

    Rx<RangeValues> rangeValues = Rx<RangeValues>(RangeValues(minAge, maxAge));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AppTextPoppins(
              text: "Filter Trip",
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
          ],
        ),
        leading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back,
              color: AppColors.black,
            ),
          ),
        ),
      ),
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
              spacing: 10, // Horizontal spacing between items
              runSpacing: 10, // Vertical spacing between rows
              children: pricesPref.map((preference) {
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
              rangeValues,
              minController,
              maxController,
              unit: "\$",
              minRange: 0,
              maxRange: 8500,
            ),
            SizedBox(height: height * 0.02),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            SizedBox(height: height * 0.02),
            // Experience Theme Section
            AppTextPoppins(
              text: "Experience Theme",
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),
            // Wrap to display the preferences
            Wrap(
              spacing: 10, // Horizontal spacing between items
              runSpacing: 10, // Vertical spacing between rows
              children: preferences.map((preference) {
                return Obx(() {
                  bool isSelected = controller.selectedPreferences
                      .contains(preference['title']);
                  return GestureDetector(
                    onTap: () {
                      controller.togglePreference(preference['title']!);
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
                          SvgPicture.asset(
                            preference['icon']!,
                            height: height * 0.03,
                          ),
                          SizedBox(width: width * 0.015),
                          AppTextInter(
                            text: preference['title']!,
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
                controller: TextEditingController(),
                // onChanged: _filterDestinations,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.black),
                ),
              ),
            ),

            SizedBox(height: height * 0.02),
            Divider(
              thickness: 1,
              color: Colors.grey.shade300,
            ),
            SizedBox(height: height * 0.02),

            //locations

            AppTextPoppins(
              text: "Rating",
              fontSize: AppSizer.fontSize16,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
            SizedBox(height: height * 0.01),

            Wrap(
              spacing: 10, // Horizontal spacing between items
              runSpacing: 10, // Vertical spacing between rows
              children: ratePref.map((preference) {
                return Obx(() {
                  bool isSelected =
                      controller.selectedRatePref.contains(preference['title']);
                  return GestureDetector(
                    onTap: () {
                      controller.toggleRatePref(preference['title']!);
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
                          SvgPicture.asset(
                            isSelected
                                ? AppSvgs.rateIconUnfill
                                : AppSvgs.rateIconUnfill,
                            height: height * 0.03,
                          ),
                          SizedBox(width: width * 0.015),
                          AppTextInter(
                            text: preference['title']!,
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
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTextPoppins(
                text: 'Clear All',
                fontSize: AppSizer.fontSize14,
                color: Colors.black,
                fontWeight: FontWeight.w500),
            CustomeButton(
              text: "56 Tours Found",
              onPressed: () {
                Navigator.pop(context);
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
    );
  }
}
