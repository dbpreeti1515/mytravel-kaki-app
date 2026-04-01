import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_contact_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/contatc_info_card.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/app_button.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/dialogues/messege_dialog.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/helper/guest_helper.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';

class CheckOutScreen extends StatefulWidget {
  final String tripId = "";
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
      // Reset coupon data when entering checkout screen
      controller.resetCouponData();
    });
  }

  @override
  void dispose() {
    controller.promoCodeController.clear();
    controller.resetCouponData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return PopScope(onPopInvokedWithResult: (didPop, result) {
      if (didPop) {
        controller.removePromoCode(context,
            controller.tripController.bookingCart.value.sId.toString());
        controller.promoCodeController.clear();
        controller.tripController.bookingCart.value.sId = "";
      }
    }, child: Obx(() {
      final cart = controller.tripController.bookingCart.value;
      log("***************** ${cart.sId}");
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
                // Clear all checkout data when going back
                controller.promoCodeController.clear();
                controller.resetCouponData();
                if (controller.tripController.bookingCart.value.sId != null) {
                  controller.removePromoCode(context, cart.sId.toString());
                }
                context.pop();
              },
              child: const Icon(Icons.arrow_back)),
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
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
                  AppTextPoppins(
                    text: "PromoCode",
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                    textAlign: TextAlign.start,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: controller.promoCodeController,
                              inputFormatters: [
                                TextInputFormatter.withFunction(
                                    (oldValue, newValue) {
                                  final upperText = newValue.text.toUpperCase();
                                  return newValue.copyWith(
                                    text: upperText,
                                    selection: TextSelection.collapsed(
                                        offset: upperText.length),
                                  );
                                }),
                              ],
                              readOnly: (cart.couponCode != null &&
                                  cart.couponCode!.isNotEmpty),
                              // suffixIcon: (cart.couponCode != null &&
                              //         cart.couponCode!.isNotEmpty)
                              //     ? GestureDetector(
                              //         onTap: () {
                              //           controller.removePromoCode(
                              //               context, cart.sId.toString());
                              //           controller.promoCodeController.clear();
                              //         },
                              //         child: const Icon(Icons.clear),
                              //       )
                              //     : null,
                            ),
                          ),
                          SizedBox(width: width * 0.01),
                          SizedBox(
                            width: width * 0.25,
                            height: height * 0.053,
                            child: AppButton(
                              text: (cart.couponCode != null &&
                                      cart.couponCode!.isNotEmpty)
                                  ? 'Remove'
                                  : 'Apply',
                              onTap: () {
                                if (cart.couponCode != null &&
                                    cart.couponCode!.isNotEmpty) {
                                  controller.removePromoCode(
                                      context, cart.sId.toString());
                                  controller.promoCodeController.clear();
                                } else if (controller
                                    .promoCodeController.text.isNotEmpty) {
                                  controller.applyPromoCode(
                                      context, cart.sId.toString());
                                } else {
                                  Fluttertoast.showToast(
                                    msg: "Please enter a promo code",
                                    toastLength: Toast.LENGTH_SHORT,
                                  );
                                }
                              },
                              borderRadiuss: width * 0.025,
                              buttonColor: AppColors.primary,
                              fontColor: AppColors.white,
                            ),
                          )
                        ],
                      ),
                      if (cart.couponCode != null &&
                          cart.couponCode!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle,
                                  color: Colors.green, size: 16),
                              const SizedBox(width: 4),
                              AppTextPoppins(
                                text: "Promo code applied",
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                bottom: height * 0.02, left: width * 0.04, right: width * 0.04),
            child: CustomeButton(
              text: "Confirm And Pay",
              onPressed: () {
                if (GuestHelper.isGuest()) {
                  MessegeDialog.showCustomAlertPopup(
                    onTap: () {
                      EditProfileController()
                          .logOutAccount(context, isGuest: true);
                    },
                    title: "You’re just one step away!",
                    description:
                        "Create an account to complete your booking and manage your travel plans with ease!",
                    onTapText: "Sign Up",
                    context: context,
                  );

                  return;
                }
                controller.promoCodeController.clear();
                controller.checkOutCart(context, cart.sId.toString());
              },
            ),
          ),
        ),
      );
    }));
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
