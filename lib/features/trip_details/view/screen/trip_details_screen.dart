import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/about_view.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/custom_tab_bar.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/itinerary_day_card.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/reviews_tab_view.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/dialogues/messege_dialog.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/helper/guest_helper.dart';
import '../../../../utils/components/image/app_cache_image.dart';
import '../../../../utils/components/shimmer/app_text_shimmer.dart';
import '../../controller/trip_controller.dart';

class TripDetailsScreen extends StatefulWidget {
  const TripDetailsScreen({super.key, required this.tripId});

  final String tripId;

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  late TripController tripController;
  final ScrollController _scrollController = ScrollController();
  bool _isHeaderVisible = true;
  double _lastOffset = 0;

  @override
  void initState() {
    super.initState();
    tripController = Get.put(TripController());
    // Set trip ID and fetch details with proper state management
    tripController.tripId.value = widget.tripId;
    tripController.getTourDetails();

    _scrollController.addListener(() {
      if (_scrollController.offset > _lastOffset &&
          _scrollController.offset > 50) {
        if (_isHeaderVisible) {
          setState(() {
            _isHeaderVisible = false;
          });
        }
      } else if (_scrollController.offset < _lastOffset) {
        if (!_isHeaderVisible) {
          setState(() {
            _isHeaderVisible = true;
          });
        }
      }
      _lastOffset = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    // Clean up when screen is disposed
    tripController.clearTourData();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          tripController.selectedSlotId.value = "";
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  children: [
                    /// Image slider
                    Obx(
                      () => !tripController.isDetailFetched.value
                          ? Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(width * 0.03),
                                    bottomRight: Radius.circular(width * 0.03),
                                  ),
                                  child: tripController
                                          .tourDetail.value.images!.isEmpty
                                      ? SizedBox(
                                          height: 340,
                                          width: double.infinity,
                                          child: SvgPicture.asset(
                                            AppSvgs.logoIcon,
                                            fit: BoxFit.scaleDown,
                                          ),
                                        )
                                      : SizedBox(
                                          height: 340,
                                          width: double.infinity,
                                          child: PageView.builder(
                                            controller: tripController
                                                .imageViewController,
                                            onPageChanged: (index) {
                                              tripController.currentPage.value =
                                                  index;
                                            },
                                            itemCount: tripController
                                                .tourDetail.value.images!.length,
                                            itemBuilder: (context, index) {
                                              return Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  CacheImage(
                                                    image: tripController
                                                        .tourDetail
                                                        .value
                                                        .images![index],
                                                    isNetworkImage: true,
                                                    fit: BoxFit.cover,
                                                    errorWidget:
                                                        SvgPicture.asset(
                                                      AppSvgs.logoIcon,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                  ),
                                                  Container(
                                                    decoration:
                                                        const BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin: Alignment
                                                            .bottomCenter,
                                                        end: Alignment
                                                            .topCenter,
                                                        colors: [
                                                          Color.fromRGBO(
                                                              32, 39, 71, 0.391),
                                                          Color.fromRGBO(
                                                              252, 243, 246,
                                                              0.1105),
                                                        ],
                                                        stops: [0.0995, 1.0604],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                ),
                                Positioned(
                                  bottom: 16,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: List.generate(
                                        tripController.tourDetail.value.images!
                                            .length,
                                        (index) => Obx(
                                          () => AnimatedContainer(
                                            duration: const Duration(
                                                milliseconds: 300),
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            width: tripController
                                                        .currentPage.value ==
                                                    index
                                                ? 12
                                                : 8,
                                            height: tripController
                                                        .currentPage.value ==
                                                    index
                                                ? 12
                                                : 8,
                                            decoration: BoxDecoration(
                                              color: tripController.currentPage
                                                          .value ==
                                                      index
                                                  ? Colors.white
                                                  : Colors.grey[400],
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                height: 340,
                                width: double.infinity,
                                color: Colors.white,
                              ),
                            ),
                    ),

                    // Details Section
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Obx(
                        () => !tripController.isDetailFetched.value
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Agency + Rating Row
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppTextInter(
                                        text: tripController
                                            .tourDetail.value.travelCategory!,
                                        fontSize: AppSizer.fontSize12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textGrey2,
                                      ),
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppSvgs.rateIcon,
                                            width: AppSizer.width * 0.035,
                                            height: AppSizer.width * 0.035,
                                          ),
                                          SizedBox(
                                              width: AppSizer.width * 0.01),
                                          AppTextInter(
                                            text:
                                                '${tripController.tourDetail.value.averageRating!.toStringAsFixed(2)} (${tripController.tourDetail.value.numberOfUsersRated ?? 0})',
                                            fontSize: AppSizer.fontSize12,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textGrey2,
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  SizedBox(height: AppSizer.height * 0.005),
                                  AppTextPoppins(
                                    text:
                                        tripController.tourDetail.value.title!,
                                    fontSize: AppSizer.fontSize16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.shelterBlack,
                                  ),
                                  SizedBox(height: AppSizer.height * 0.005),
                                  AppTextInter(
                                    text:
                                        '${tripController.tourDetail.value.totalDurationDays ?? 0} Days and ${tripController.tourDetail.value.totalDurationNights ?? 0} Nights',
                                    fontSize: AppSizer.fontSize14,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGrey1,
                                  ),
                                  SizedBox(height: AppSizer.height * 0.005),
                                  AppTextInter(
                                    text:
                                        '${tripController.tourDetail.value.city}, ${tripController.tourDetail.value.state}',
                                    fontSize: AppSizer.fontSize12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGrey1,
                                  ),
                                ],
                              )
                            : Align(
                                alignment: Alignment.bottomLeft,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    showShimmerOnText(width: width * 0.2),
                                    SizedBox(height: AppSizer.height * 0.005),
                                    showShimmerOnText(width: width * 0.4),
                                    SizedBox(
                                      height: AppSizer.height * 0.005,
                                    ),
                                    showShimmerOnText(width: width * 0.25),
                                    SizedBox(height: AppSizer.height * 0.005),
                                  ],
                                ),
                              ),
                      ),
                    ),

                    // CUSTOM TAB BAR
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: AppSizer.width * 0.05,
                          vertical: AppSizer.width * 0.027),
                      child: Obx(
                        () => CustomTabBar(
                          selectedIndex: tripController.selectedIndex.value,
                          onTap: tripController.onTabTapped,
                        ),
                      ),
                    ),

                    Obx(() => !tripController.isDetailFetched.value
                        ? IndexedStack(
                            index: tripController.selectedIndex.value,
                            children: [
                              AboutTabView(),
                              ItineraryTabView(),
                              ReviewsTabView(),
                            ],
                          )
                        : Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              height: height * 0.15,
                              width: width * 0.95,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                            ),
                          )),
                  ],
                ),
              ),

              // Sticky Top Bar with Animation
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                top: _isHeaderVisible ? 16 : -100,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circularIconButton(Icons.arrow_back, () {
                      // Clear tour data when going back
                      tripController.selectedSlotId.value = "";
                      context.pop();
                    }),
                    _circularIconButton(Icons.file_download_outlined, () {
                      context.push(AppRoutes.pdfViewScreen,
                          extra: tripController.tourDetail.value.id);
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Obx(() {
            final slots = tripController.tourDetail.value.availableSlot ?? [];
            AvailableSlot? selectedSlot;

            if (slots.isNotEmpty) {
              if (tripController.selectedSlotId.value.isNotEmpty) {
                selectedSlot = slots.firstWhere(
                  (slot) => slot.id == tripController.selectedSlotId.value,
                  orElse: () => slots.first,
                );
              } else {
                selectedSlot = slots.first;
              }
            } else {
              selectedSlot = null;
            }

            final priceToShow = selectedSlot?.price ?? 0;
            final discountShow = selectedSlot?.discountedPrice ?? 0;

            return !tripController.isDetailFetched.value
                ? Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    height: height * 0.1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Price Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            if (priceToShow > 0 && discountShow > 0)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  AppTextPoppins(
                                    text: "From ",
                                    fontSize: AppSizer.fontSize12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGrey,
                                  ),
                                  AppTextPoppins(
                                    text:
                                        "RM ${priceToShow.toStringAsFixed(2)}",
                                    fontSize: AppSizer.fontSize12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGrey,
                                    textDecoration: TextDecoration.lineThrough,
                                  ),
                                ],
                              )
                            else
                              SizedBox(height: width * 0.05),
                            Row(
                              children: [
                                AppTextPoppins(
                                  text:
                                      "RM ${discountShow == 0.0 ? priceToShow.toStringAsFixed(2) : discountShow.toStringAsFixed(2)}",
                                  fontSize: AppSizer.fontSize16,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                                AppTextPoppins(
                                  text: " per person",
                                  fontSize: AppSizer.fontSize12,
                                  color: AppColors.textGrey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Book Now Button
                        CustomeButton(
                          text: "Book Now!",
                          onPressed: () {
                            if (tripController.selectedSlotId.value.isEmpty) {
                              Fluttertoast.showToast(
                                msg: "Please select a slot before booking",
                              );
                              return;
                            }

                            // Check if there are enough slots available
                            final slots =
                                tripController.tourDetail.value.availableSlot ??
                                    [];
                            final selectedSlot = slots.firstWhereOrNull(
                              (slot) =>
                                  slot.id ==
                                  tripController.selectedSlotId.value,
                            );

                            if (selectedSlot != null) {
                              int availableSlots = selectedSlot.totalSlots ?? 0;

                              log("availableSlots: $availableSlots");
                              if (availableSlots <= 0) {
                                Fluttertoast.showToast(
                                  msg: "Not enough slots available",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                );
                                return;
                              }
                            }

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

                            log("🚀 Starting booking process for trip ID: ${tripController.selectedSlotId.value}");
                            tripController.addAndUpdateCart(
                                widget.tripId, context);
                            log("---------------------navigate to contact screen : ${widget.tripId}");
                          },
                          buttonWidth: 30,
                          verticalPadding: 1,
                          horizontalPadding: width * 0.1,
                          borderRadius: width * 0.2,
                        ),
                      ],
                    ),
                  )
                : SizedBox();
          }),
        ),
      ),
    );
  }

  Widget _circularIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xA6E8ECEA),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black, size: 24),
      ),
    );
  }
}
