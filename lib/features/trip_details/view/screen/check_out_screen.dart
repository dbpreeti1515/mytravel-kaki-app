// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
// import 'package:my_travel_kaki_app/features/trip_details/controller/trip_contact_controller.dart';
// import 'package:my_travel_kaki_app/features/trip_details/view/widgets/contatc_info_card.dart';
// import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
// import 'package:shimmer/shimmer.dart';

// import '../../../../utils/components/text/app_text.dart';
// import '../../../../utils/constants/app_colors.dart';

// class CheckOutScreen extends StatefulWidget {
//   const CheckOutScreen({super.key});

//   @override
//   State<CheckOutScreen> createState() => _CheckOutScreenState();
// }

// class _CheckOutScreenState extends State<CheckOutScreen> {
//   final TripContactController controller = Get.put(TripContactController());
//   final profileController = Get.find<ProfileController>();

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       // controller.getTourDetails(widget.tripId);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     // final user = profileController.userData.value;
//     // controller.isGuestUpdated.value = false;

//     return Scaffold(
//       appBar: AppBar(
//         title: AppTextPoppins(
//           text: "Contact Info",
//           fontSize: 18,
//           fontWeight: FontWeight.w600,
//           color: AppColors.black,
//         ),
//         centerTitle: true,
//         leading: GestureDetector(
//             onTap: () {
//               Navigator.pop(context);
//             },
//             child: Icon(Icons.arrow_back)),
//         backgroundColor: AppColors.white,
//         elevation: 0,
//       ),
//       body: SafeArea(
//         child: Obx(() {
//           // controller.isLoading.value;
//           final cart = controller.tripController.bookingCart.value;

//           return Padding(
//             padding: EdgeInsets.symmetric(horizontal: width * 0.04),
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Obx(() {
//                     return ContatcInfoCard(
//                       booking: {
//                         "category": cart.travelCategory ?? "Unknown",
//                         "title": cart.title?.trim() ?? "",
//                         "location": "${cart.city ?? ''}, ${cart.state ?? ''}",
//                         "duration":
//                             "${cart.totalDurationDays ?? 0} Day, ${cart.totalDurationNights ?? 0} Night",
//                         "imageUrl": cart.images?.isNotEmpty == true
//                             ? cart.images![0]
//                             : "",
//                         "date": cart.dateRange ?? "Unknown",
//                         "guests":
//                             "${cart.adults ?? 0} adults, ${cart.children ?? 0} children",
//                         "rating": (cart.averageRating ?? 0).toStringAsFixed(2),
//                         "reviews": "${cart.numberOfUsersRated ?? 0}",
//                         "policy": cart.freeCancellationMessage ?? "",
//                         "total": "${cart.total ?? 0}",
//                       },
//                     );
//                   }),
//                   SizedBox(
//                     height: height * 0.01,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         }),
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.only(
//               bottom: height * 0.02, left: width * 0.04, right: width * 0.04),
//           child: Obx(
//             () => CustomeButton(
//               text: "Next",
//               onPressed: () {
//                 controller.checkOutCart(context);
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// //-card shimmer

// Widget buildShimmerCard(double width, double height) {
//   return Shimmer.fromColors(
//     baseColor: Colors.grey[300]!,
//     highlightColor: Colors.grey[100]!,
//     child: Container(
//       margin: EdgeInsets.only(bottom: height * 0.02),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       padding: EdgeInsets.all(width * 0.04),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: width * 0.2,
//                 height: width * 0.2,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               SizedBox(width: width * 0.04),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       height: 12,
//                       width: width * 0.4,
//                       color: Colors.grey[300],
//                     ),
//                     SizedBox(height: 8),
//                     Container(
//                       height: 14,
//                       width: width * 0.6,
//                       color: Colors.grey[300],
//                     ),
//                     SizedBox(height: 8),
//                     Container(
//                       height: 12,
//                       width: width * 0.3,
//                       color: Colors.grey[300],
//                     ),
//                   ],
//                 ),
//               )
//             ],
//           ),
//           SizedBox(height: height * 0.02),
//           Container(
//             height: 16,
//             width: width * 0.7,
//             color: Colors.grey[300],
//           ),
//         ],
//       ),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_contact_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/contatc_info_card.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  final TripContactController controller = Get.put(TripContactController());
  final profileController = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // controller.getTourDetails(widget.tripId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: AppTextPoppins(
          text: "Contact Info",
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.black,
        ),
        centerTitle: true,
        leading: GestureDetector(
            onTap: () => context.pop(), child: const Icon(Icons.arrow_back)),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() {
          final cart = controller.tripController.bookingCart.value;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ContatcInfoCard(
                    booking: {
                      "category": cart.travelCategory ?? "Unknown",
                      "title": cart.title?.trim() ?? "",
                      "location": "${cart.city ?? ''}, ${cart.state ?? ''}",
                      "duration":
                          "${cart.totalDurationDays ?? 0} Day, ${cart.totalDurationNights ?? 0} Night",
                      "imageUrl": cart.images?.isNotEmpty == true
                          ? cart.images![0]
                          : "",
                      "date": cart.dateRange ?? "Unknown",
                      "guests":
                          "${cart.adults ?? 0} adults, ${cart.children ?? 0} children",
                      "rating": (cart.averageRating ?? 0).toStringAsFixed(2),
                      "reviews": "${cart.numberOfUsersRated ?? 0}",
                      "policy": cart.freeCancellationMessage ?? "",
                      "total": "${cart.total ?? 0}",
                    },
                  ),
                  SizedBox(height: height * 0.01),
                ],
              ),
            ),
          );
        }),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
              bottom: height * 0.02, left: width * 0.04, right: width * 0.04),
          child: CustomeButton(
            text: "Confirm And Pay",
            onPressed: () {
              controller.checkOutCart(context);
            },
          ),
        ),
      ),
    );
  }
}

/// shimmer widget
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
                        color: Colors.grey[300]),
                    SizedBox(height: 8),
                    Container(
                        height: 14,
                        width: width * 0.6,
                        color: Colors.grey[300]),
                    SizedBox(height: 8),
                    Container(
                        height: 12,
                        width: width * 0.3,
                        color: Colors.grey[300]),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: height * 0.02),
          Container(height: 16, width: width * 0.7, color: Colors.grey[300]),
        ],
      ),
    ),
  );
}
