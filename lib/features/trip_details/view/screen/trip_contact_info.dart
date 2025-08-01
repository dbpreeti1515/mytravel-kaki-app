import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../booking_history/controller/booking_history_controller.dart';
import '../../../booking_history/view/screen/booking_details_screen.dart';
import '../../../booking_history/view/widgets/booking_card.dart';

class TripContactInfoScreen extends StatelessWidget {
  TripContactInfoScreen({super.key});
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  final nameController = TextEditingController(text: "Kevin Khoo");
  final emailController = TextEditingController(text: "Kevin_khoo@gmail.com");
  final passwordController = TextEditingController(text: "J89563356");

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
                  Column(
                    children: controller.currentList
                        .map((booking) => GestureDetector(
                              onTap: () {
                                context
                                    .pushNamed(RouteConstants.bookingDetails);
                                print(
                                    "--------------------bookingdetails-------screen navigate-------");
                              },
                              child: BookingCard(
                                booking: booking,
                                selectedTab: controller.selectedTab.value,
                              ),
                            ))
                        .toList(),
                  ),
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
                  Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: height * 0.015),
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.04, vertical: height * 0.015),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 3))
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header row
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildInputField(
                                    context, "Name", nameController),
                                SizedBox(height: height * 0.015),
                                buildInputField(
                                    context, "Email", emailController),
                                SizedBox(height: height * 0.015),
                                buildInputField(context, "Passport number",
                                    passwordController),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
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
