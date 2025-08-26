import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_contact_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/contatc_info_card.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../booking_history/view/screen/booking_details_screen.dart';
import '../../model/guest_model.dart';

class TripContactInfoScreen extends StatefulWidget {
  final String tripId = "";
  const TripContactInfoScreen({super.key});

  @override
  State<TripContactInfoScreen> createState() => _TripContactInfoScreenState();
}

class _TripContactInfoScreenState extends State<TripContactInfoScreen> {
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

    final user = profileController.userData.value;
    controller.isGuestUpdated.value = false;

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
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back)),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() {
          controller.isLoading.value;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() {
                    final cart = controller.tripController.bookingCart.value;

                    return ContatcInfoCard(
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
                    );
                  }),
                  SizedBox(
                    height: height * 0.01,
                  ),
                  Obx(
                    () => !controller.isGuestUpdated.value
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                              SizedBox(
                                height: height * 0.01,
                              ),
                              Container(
                                margin: EdgeInsets.only(bottom: height * 0.015),
                                padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.04,
                                    vertical: height * 0.015),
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
                                    buildInputField(
                                        context,
                                        "Name",
                                        isReadOnly: true,
                                        TextEditingController(
                                            text: user?.name ?? "")),
                                    SizedBox(height: height * 0.015),
                                    buildInputField(
                                      context,
                                      "Email",
                                      isReadOnly: true,
                                      TextEditingController(
                                          text: user?.email ?? ""),
                                    ),
                                    SizedBox(height: height * 0.015),
                                    buildInputField(
                                        context,
                                        "Passport Number",
                                        isReadOnly: true,
                                        TextEditingController(
                                            text: user?.passportNumber ?? ""),
                                        keyboardType: TextInputType.number),
                                    SizedBox(height: height * 0.015),
                                  ],
                                ),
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
                              Obx(() {
                                return SingleChildScrollView(
                                  padding: EdgeInsets.all(width * 0.015),
                                  child: Column(
                                    children: [
                                      for (int i = 0;
                                          i < controller.guests.length;
                                          i++)
                                        GuestForm(
                                          index: i,
                                          guest: controller.guests[i],
                                          onRemove: () =>
                                              controller.removeGuest(i),
                                          onUpdate: (name, password, age) {
                                            controller.updateGuest(
                                                i, name, password, age);
                                          },
                                        ),
                                    ],
                                  ),
                                );
                              }),
                              SizedBox(
                                height: height * 0.01,
                              ),
                              CustomeButton(
                                text: "Add Guest",
                                onPressed: controller.addGuest,
                                colour: Colors.white,
                                borderWidth: 1,
                                textColour: Colors.black87,
                                borderColor: AppColors.primary,
                              ),
                            ],
                          )
                        : SizedBox(),
                  ),
                  SizedBox(
                    height: height * 0.02,
                  ),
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
          child: Obx(
            () => CustomeButton(
              text:
                  !controller.isGuestUpdated.value ? "Next" : "Confirm And Pay",
              onPressed: () {
                if (!controller.isGuestUpdated.value) {
                  controller.addGuestAndUpdateCart(context);
                  for (var guest in controller.guests) {
                    print(
                        'Guest: ${guest.name}, ${guest.passportNumber}, ${guest.age}');
                  }
                } else {
                  controller.checkOutCart(context);
                }
              },
            ),
          ),
        ),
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
