import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_contact_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/contatc_info_card.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../booking_history/controller/booking_history_controller.dart';
import '../../../booking_history/view/screen/booking_details_screen.dart';
import '../../../booking_history/view/widgets/booking_card.dart';

class TripContactInfoScreen extends StatefulWidget {
  final String tripId;
  TripContactInfoScreen({super.key, required this.tripId});

  @override
  State<TripContactInfoScreen> createState() => _TripContactInfoScreenState();
}

class _TripContactInfoScreenState extends State<TripContactInfoScreen> {
  final TripContactController controller = Get.put(TripContactController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getTourDetails(widget.tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: AppTextPoppins(
            text: "Contact Info",
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back)),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ContatcInfoCard(
                    // booking: controller.currentList.first,
                    booking: {
                      "title": "Trip to Bali",
                      "location": "Bali",
                      "duration": "3 days",
                      "canceledOn": "2022-01-01",
                    },
                  ),
                  // Column(
                  //   children: controller.currentList
                  //       .map((booking) => GestureDetector(
                  //             onTap: () {
                  //               context
                  //                   .pushNamed(RouteConstants.bookingDetails);
                  //               print(
                  //                   "--------------------bookingdetails-------screen navigate-------");
                  //             },
                  //             child: BookingCard(
                  //               booking: booking,
                  //               selectedTab: controller.selectedTab.value,
                  //             ),
                  //           ))
                  //       .toList(),
                  // ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  AppTextPoppins(
                    text: "Contact Details",
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  // Column(
                  //   children: [
                  //     Container(
                  //       margin: EdgeInsets.only(bottom: height * 0.015),
                  //       padding: EdgeInsets.symmetric(
                  //           horizontal: width * 0.04, vertical: height * 0.015),
                  //       decoration: BoxDecoration(
                  //         color: Colors.white,
                  //         borderRadius: BorderRadius.circular(12),
                  //         boxShadow: [
                  //           BoxShadow(
                  //               color: Colors.black12,
                  //               blurRadius: 6,
                  //               offset: Offset(0, 3))
                  //         ],
                  //       ),
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           // Header row
                  //           Column(
                  //             crossAxisAlignment: CrossAxisAlignment.start,
                  //             children: [
                  //               buildInputField(
                  //                   context, "Name", nameController),
                  //               SizedBox(height: height * 0.015),
                  //               buildInputField(
                  //                   context, "Email", emailController),
                  //               SizedBox(height: height * 0.015),
                  //               buildInputField(context, "Passport number",
                  //                   passwordController),
                  //             ],
                  //           )
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  AppTextPoppins(
                    text: "Guest",
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  ExpandableGuestCard(
                    index: 0,
                    isRemove: true,
                  ),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  CustomeButton(
                    text: "Add Guest",
                    onPressed: () {},
                    colour: Colors.white,
                    borderWidth: 1,
                    textColour: Colors.black87,
                    borderColor: AppColors.primary,
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
                  CustomeButton(
                    text: "Next",
                    onPressed: () {},
                  ),
                  SizedBox(
                    height: height * 0.08,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

//-card shimmer

Widget buildShimmerCard(double width, double height) {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(
      margin: EdgeInsets.only(bottom: height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(width * 0.04),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: width * 0.2,
                height: width * 0.2,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(width: width * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 12,
                      width: width * 0.4,
                      color: Colors.grey[300],
                    ),
                    SizedBox(height: 8),
                    Container(
                      height: 14,
                      width: width * 0.6,
                      color: Colors.grey[300],
                    ),
                    SizedBox(height: 8),
                    Container(
                      height: 12,
                      width: width * 0.3,
                      color: Colors.grey[300],
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: height * 0.02),
          Container(
            height: 16,
            width: width * 0.7,
            color: Colors.grey[300],
          ),
        ],
      ),
    ),
  );
}
