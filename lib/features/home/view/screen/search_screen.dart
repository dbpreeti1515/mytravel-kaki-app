// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:go_router/go_router.dart';
// import 'package:my_travel_kaki_app/utils/components/textfeild/app_textfeild.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
// import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
// import '../../../../utils/components/buttons/custom_button.dart';
// import '../../../../utils/components/textfeild/custom_textfield.dart';
// import '../../../../utils/constants/routers.dart';
// import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
//
// import '../../../auth/controller/signup_controller.dart';
//
// class SearchScreen extends StatelessWidget {
//   final SignupController controller = Get.put(SignupController());
//   final TextEditingController emailController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background Image (already provided)
//           Image.asset(AppImages.auth_bg, fit: BoxFit.cover, height: double.infinity, width: double.infinity),
//
//           // Sign Up text positioned outside the white container
//           Positioned(
//             top: height * 0.08, // Adjust position
//             left: width * 0.07,
//             child : GestureDetector(
//                 onTap: (){
//                   context.pop();
//                 },child: SvgPicture.asset(AppSvgs.back_icon, color: Colors.white)),
//           ),
//           Positioned(
//             top: height * 0.17, // Adjust position
//             left: width * 0.07, // Adjust position from left
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 AppTextPoppins(
//                   text: 'Search',
//                   fontSize: AppSizer.fontSize24,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//
//                 SizedBox(width: width * 0.56),
//                 Image.asset(AppImages.filter_icon, height: height * 0.045),
//                 SizedBox(width: width * 0.03),
//               ],
//             ),
//           ),
//
//           // White container at the bottom
//           Positioned(
//             bottom: 0, // Position at the bottom of the screen
//             left: 0,
//             right: 0,
//             child: Container(
//               height: height * 0.75,
//               padding: EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   topRight: Radius.circular(20),
//                 ), // Rounded top corners
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 10,
//                     offset: Offset(0, -1), // Adjusting shadow to be on top
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Text below the title
//                   SizedBox(height: 10),
//                   AppTextPoppins(
//                     text: "Let's find your next great experience",
//                     fontSize: AppSizer.fontSize16, color: Colors.black
//                     , fontWeight: FontWeight.w500,
//                   ),
//                   AppTextPoppins(
//                     text: 'Discover destinations curated for you.',
//                     fontSize: AppSizer.fontSize12, color: Colors.black45
//                   ),
//                   SizedBox(height: 30),
//                   // Email Field
//                   Container(
//                     height: 48,
//                     padding: EdgeInsets.symmetric(horizontal: width * 0.04),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade500),
//                     ),
//                     child: Row(
//                       children: [
//                         SvgPicture.asset(AppSvgs.searchIcon, height: 20, color: Colors.black,),
//                         SizedBox(width: width * 0.03),
//                         const AppTextPoppins(
//                           text: '|   Search',
//                           fontSize: 14,
//                           color: Colors.grey,
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: AppRes.height*0.02,),
//                   Row(
//                     children: [
//                       Image.asset(AppImages.map_icon, height: height * 0.051),
//                       AppTextPoppins(
//                         text: 'Top Picks for 2025!',
//                       fontSize: AppSizer.fontSize16, color: Colors.black,
//                       fontWeight: FontWeight.w600,),
//                     ],
//                   ),
//                   SizedBox(height: AppRes.height*0.02,),
//
//                   Image.asset(AppImages.dummyPlaceOne, height: height * 0.15),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../auth/controller/signup_controller.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final SignupController controller = Get.put(SignupController());

  final TextEditingController emailController = TextEditingController();

  // Sample list of items to display in dropdown
  final List<String> _destinations = [
    "Paris",
    "Eiffel Tower",
    "Paris, Ontario",
    "Madagascar",
    "India",
    "China",
    "Australia",
    "Norway",
  ];

  List<String> _filteredDestinations = [];

  @override
  void initState() {
    super.initState();
    _filteredDestinations = _destinations; // Show all initially
  }

  // Function to filter destinations based on search query
  void _filterDestinations(String query) {
    final filtered = _destinations
        .where((destination) =>
            destination.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      _filteredDestinations = filtered;
    });
  }

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image (already provided)
          Image.asset(AppImages.auth_bg,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity),

          // Sign Up text positioned outside the white container
          Positioned(
            top: height * 0.08,
            left: width * 0.07,
            child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child:
                    SvgPicture.asset(AppSvgs.back_icon, color: Colors.white)),
          ),

          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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

          // White container at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ), // Rounded top corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -1), // Adjusting shadow to be on top
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text below the title
                    SizedBox(height: 10),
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
                    SizedBox(height: 30),

                    // Email Field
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
                        controller: _searchController,
                        onChanged: _filterDestinations,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search",
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(Icons.search, color: Colors.black),
                        ),
                      ),
                    ),
                    SizedBox(height: AppRes.height * 0.02),

                    // // Display filtered results
                    // _filteredDestinations.isNotEmpty ?  Flexible(
                    //   child: ListView.builder(
                    //     itemCount: _filteredDestinations.length < 5 ? _filteredDestinations.length : 5,
                    //     itemBuilder: (context, index) {
                    //       return ListTile(
                    //         title: Text(_filteredDestinations[index]),
                    //         leading: Icon(Icons.location_on),
                    //         onTap: () {
                    //           // Handle item tap if needed
                    //         },
                    //       );
                    //     },
                    //   ),
                    // ) : SizedBox.shrink(),
                    // SizedBox(height: AppRes.height * 0.02),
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

                    // Places Section with rounded corners
                    Row(
                      children: [
                        // Place 1 (with rounded top-left corner)
                        ClipRRect(
                          borderRadius:
                              BorderRadius.only(topLeft: Radius.circular(15)),
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceOne,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'Hungary',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        ClipRRect(
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceTwo,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'Madagascar',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        ClipRRect(
                          borderRadius:
                              BorderRadius.only(topRight: Radius.circular(15)),
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceThree,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'China',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: AppRes.height * 0.02),

                    Row(
                      children: [
                        // Place 1 (with rounded top-left corner)
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(15)),
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceFour,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'Norway',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        ClipRRect(
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceOne,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'India',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.02),
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(15)),
                          child: Stack(
                            children: [
                              Image.asset(AppImages.dummyPlaceTwo,
                                  height: height * 0.106),
                              Positioned(
                                bottom: 2,
                                left: width * 0.02,
                                child: AppTextPoppins(
                                    text: 'Australia',
                                    fontSize: AppSizer.fontSize12,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: AppRes.height * 0.02),

                    Card(
                        elevation: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: width * 0.04,
                              vertical: height * 0.02),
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
                        )),

                    SizedBox(height: AppRes.height * 0.02),

                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02, vertical: height * 0.02),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppTextPoppins(
                              text: 'Clear All',
                              fontSize: AppSizer.fontSize14,
                              color: Colors.black,
                              fontWeight: FontWeight.w500),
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
}
