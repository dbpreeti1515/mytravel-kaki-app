// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../utils/components/image/app_cache_image.dart';
import '../../../../utils/components/shimmer/app_text_shimmer.dart';
import '../../controller/trip_controller.dart';
import '../widgets/ride_icon_line_text.dart';

class TripDetailsScreen extends StatefulWidget {
  const TripDetailsScreen({super.key, required this.tripId});

  final String tripId;

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  late TripController tripController;

  @override
  void initState() {
    super.initState();
    tripController = Get.put(TripController());
    // Set trip ID and fetch details with proper state management
    tripController.tripId.value = widget.tripId;
    tripController.getTourDetails();
  }

  @override
  void dispose() {
    // Clean up when screen is disposed
    tripController.clearTourData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // log("-------------------tripId : ${tripController.tripId.value} = ${widget.tripId}");
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          tripController.selectedSlotId.value = "";
        }
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  /// Image slider with buttons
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
                                                  errorWidget: SvgPicture.asset(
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
                                                      end: Alignment.topCenter,
                                                      colors: [
                                                        Color.fromRGBO(
                                                            32, 39, 71, 0.391),
                                                        Color.fromRGBO(252, 243,
                                                            246, 0.1105),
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
                                top: 16,
                                left: 16,
                                right: 16,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _circularIconButton(Icons.arrow_back, () {
                                      // Clear tour data when going back

                                      tripController.selectedSlotId.value = "";
                                      context.pop();
                                    }),
                                    _circularIconButton(
                                        Icons.file_download_outlined, () {
                                      context.push(AppRoutes.pdf_view_screen,
                                          extra: tripController
                                              .tourDetail.value.id);
                                    }),
                                  ],
                                ),
                              ),
                              Positioned(
                                bottom: 16,
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      tripController
                                          .tourDetail.value.images!.length,
                                      (index) => Obx(
                                        () => AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 300),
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
                                            color: tripController
                                                        .currentPage.value ==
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
                                    Text(
                                      tripController
                                          .tourDetail.value.travelCategory!,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF515151),
                                        letterSpacing: 0.02,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.star,
                                          color: Color(0xFFDDB832),
                                          size: 14,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${tripController.tourDetail.value.averageRating!.toStringAsFixed(2)} (${tripController.tourDetail.value.numberOfUsersRated ?? 0})',
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF515151),
                                            letterSpacing: 0.02,
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  tripController.tourDetail.value.title!,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF121212),
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${tripController.tourDetail.value.totalDurationDays ?? 0} Days and ${tripController.tourDetail.value.totalDurationNights ?? 0} Nights',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF686868),
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${tripController.tourDetail.value.city}, ${tripController.tourDetail.value.state}',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textGrey1,
                                    height: 1.3,
                                  ),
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
                                  const SizedBox(height: 8),
                                  showShimmerOnText(width: width * 0.4),
                                  SizedBox(
                                    height: 8,
                                  ),
                                  showShimmerOnText(width: width * 0.25),
                                  SizedBox(height: 8),
                                ],
                              ),
                            ),
                    ),
                  ),

                  ///
                  // 1. CUSTOM TAB BAR
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 16.0),
                    child: Obx(
                      () => CustomTabBar(
                        selectedIndex: tripController.selectedIndex.value,
                        onTap: tripController.onTabTapped,
                      ),
                    ),
                  ),

                  Obx(() => !tripController.isDetailFetched.value
                      ? Container(
                          constraints: BoxConstraints(
                            minHeight: height * 0.5,
                            maxHeight: height * 1.5,
                          ),
                          child: PageView(
                            physics: NeverScrollableScrollPhysics(),
                            controller: tripController.pageController,
                            onPageChanged: (index) {
                              tripController.selectedIndex.value = index;
                            },
                            children: [
                              AboutTabView(),
                              ItineraryTabView(),
                              ReviewsTabView(),
                            ],
                          ),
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
                                      text: "RM $priceToShow",
                                      fontSize: AppSizer.fontSize12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textGrey,
                                      textDecoration:
                                          TextDecoration.lineThrough,
                                    ),
                                  ],
                                )
                              else
                                SizedBox(height: width * 0.05),
                              Row(
                                children: [
                                  AppTextPoppins(
                                    text:
                                        "RM ${discountShow == 0.0 ? priceToShow : discountShow}",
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
                                  backgroundColor: AppColors.redColor,
                                  textColor: AppColors.white,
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
          )),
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

// The new custom TabBar built from scratch
class CustomTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomTabBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTabItem(index: 0, icon: Icons.person_outline, text: 'About'),
        const SizedBox(width: 16),
        _buildTabItem(index: 1, icon: Icons.place, text: 'Itinerary'),
        const SizedBox(width: 16),
        _buildTabItem(index: 2, icon: Icons.star_border, text: 'Reviews'),
      ],
    );
  }

  Widget _buildTabItem({
    required int index,
    required IconData icon,
    required String text,
  }) {
    final bool isSelected = selectedIndex == index;

    // Active tab decoration
    final activeDecoration = BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(38.0),
      border: Border.all(color: AppColors.primary, width: 1),
    );

    // Inactive tab decoration
    final inactiveDecoration = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(38.0),
      border: Border.all(color: const Color(0xFFE8ECEA), width: 1),
    );

    // Active text style
    const activeTextStyle = TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: Colors.white,
    );

    // Inactive text style
    const inactiveTextStyle = TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: Color(0xFF1F2937),
    );

    return SizedBox(
      width: AppSizer.width * 0.25,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          decoration: isSelected ? activeDecoration : inactiveDecoration,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isSelected ? Colors.white : inactiveTextStyle.color,
              ),
              const SizedBox(width: 8),
              Text(
                text,
                style: isSelected ? activeTextStyle : inactiveTextStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- CONTENT WIDGETS WITH UPDATED STYLES ---

// About Tab: Now stateful for "Read More" functionality
class AboutTabView extends StatefulWidget {
  const AboutTabView({super.key});

  @override
  State<AboutTabView> createState() => _AboutTabViewState();
}

class _AboutTabViewState extends State<AboutTabView> {
  TripController tripController = Get.put(TripController());

  bool _isExpanded = false;

  // Text Styles defined from the details
  final TextStyle headTextStyle = const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: AppColors.shadeBlack,
      height: 24.0 / 16.0);
  final TextStyle subTextStyle = const TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.textGrey1,
      height: 20.0 / 14.0);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final longText =
        tripController.tourDetail.value.about ?? 'Description UnAvailable';
    final shortText =
        longText.length > 100 ? '${longText.substring(0, 70)}...' : longText;

    return Obx(() {
      final detail = tripController.tourDetail.value;

      return !tripController.isDetailFetched.value
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Trip Highlights Card
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.0),
                      border:
                          Border.all(color: const Color(0xFFD1D3DB), width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Trip Highlights', style: headTextStyle),
                        const SizedBox(height: 2),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.fastOutSlowIn,
                          child: RichText(
                            text: TextSpan(
                              style: subTextStyle,
                              children: [
                                TextSpan(
                                  text: _isExpanded ? longText : shortText,
                                ),
                                longText.length > 100
                                    ? TextSpan(
                                        text: _isExpanded
                                            ? ' Read Less...'
                                            : ' Read More...',
                                        style: subTextStyle.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            setState(() {
                                              _isExpanded = !_isExpanded;
                                            });
                                          },
                                      )
                                    : const TextSpan(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Language',
                          style: const TextStyle(
                            color: AppColors.shadeBlack,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          detail.languages?.join(', ') ?? '',
                          style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFFDA7F03),
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),

                  // Inclusions & Exclusions
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "What's Included In This Experience?",
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          height: 24 / 18,
                          color: AppColors.shadeBlack,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Inclusions
                      Text(
                        "Inclusions",
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          height: 24 / 16,
                          color: Color(0xFF198F51),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...(detail.inclusion ?? []).map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  color: Color(0xFF198F51),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 12,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: width * .008),
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    height: 20 / 14,
                                    color: AppColors.textGrey1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: width * .012),

                      // Exclusions
                      Text(
                        "Exclusions",
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          height: 24 / 16,
                          color: Color(0xFFE04435),
                        ),
                      ),
                      SizedBox(height: width * .01),
                      ...(detail.exclusion ?? []).map(
                        (item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 14,
                                height: 14,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xFFE04435),
                                    width: 0.88,
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 12,
                                  color: Color(0xFFE04435),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    height: 20 / 14,
                                    color: AppColors.textGrey1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      AppTextPoppins(
                        text: "Available Dates",
                        color: AppColors.shelterBlack,
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w500,
                      ),
                      const SizedBox(height: 8),
                      // Available Slots
                      (detail.availableSlot ?? []).isNotEmpty
                          ? SizedBox(
                              height: AppSizer.height * 0.17,
                              child: ListView.separated(
                                padding: EdgeInsets.only(right: width * 0.03),
                                scrollDirection: Axis.horizontal,
                                itemCount: detail.availableSlot!.length,
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                separatorBuilder: (_, __) =>
                                    SizedBox(width: width * 0.02),
                                itemBuilder: (_, index) {
                                  final availableSlot =
                                      detail.availableSlot![index];
                                  final date = availableSlot.date ?? 'N/A';
                                  final time =
                                      '${availableSlot.reportingTime ?? 'N/A'} - ${availableSlot.departureTime ?? 'N/A'}';
                                  final description =
                                      'Slot available: ${availableSlot.totalSlots ?? 'N/A'}';
                                  final originalPrice =
                                      '${availableSlot.price ?? 0}';
                                  final discountedPrice =
                                      availableSlot.discountedPrice ?? 0.0;
                                  return GestureDetector(
                                    onTap: () {
                                      tripController.selectedSlotId.value =
                                          availableSlot.id ?? '';
                                    },
                                    child: Obx(
                                      () => Container(
                                        width: width * 0.65,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.01),
                                        padding: const EdgeInsets.all(16.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border: Border.all(
                                            color: availableSlot.id ==
                                                    tripController
                                                        .selectedSlotId.value
                                                ? AppColors.primary
                                                : AppColors
                                                    .containerLightGreyBorder,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            AppTextPoppins(
                                              text: date,
                                              fontSize: AppSizer.fontSize14,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.primary,
                                            ),
                                            const SizedBox(height: 2),
                                            AppTextPoppins(
                                              text: time,
                                              fontSize: AppSizer.fontSize12,
                                              color: Colors.black87,
                                            ),
                                            const SizedBox(height: 2),
                                            AppTextPoppins(
                                              text: description,
                                              fontSize: AppSizer.fontSize12,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black54,
                                            ),
                                            const SizedBox(height: 12),
                                            Row(
                                              children: [
                                                if (discountedPrice > 0)
                                                  AppTextPoppins(
                                                    text: 'From ',
                                                    fontSize:
                                                        AppSizer.fontSize12,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black54,
                                                  ),
                                                if (discountedPrice > 0)
                                                  AppTextPoppins(
                                                    text: originalPrice,
                                                    fontSize:
                                                        AppSizer.fontSize14,
                                                    fontWeight: FontWeight.w400,
                                                    textDecoration:
                                                        TextDecoration
                                                            .lineThrough,
                                                    color: Colors.grey,
                                                  ),
                                                if (discountedPrice > 0) SizedBox(width: 8),
                                                AppTextPoppins(
                                                  text:
                                                      '${discountedPrice == 0 ? originalPrice : discountedPrice}',
                                                  fontSize: AppSizer.fontSize12,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.primary,
                                                ),
                                                const SizedBox(width: 4),
                                                AppTextPoppins(
                                                  text: 'per person',
                                                  fontSize: AppSizer.fontSize12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black54,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                          : const SizedBox(
                              child: Center(
                                child: Text("No Slots Available"),
                              ),
                            ),
                    ],
                  ),
                ],
              ),
            )
          : const SizedBox();
    });
  }
}

// Itinerary Tab
class ItineraryTabView extends StatelessWidget {
  ItineraryTabView({super.key});

  TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => !tripController.isDetailFetched.value &&
              tripController.tourDetail.value.itinerary != null
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount:
                        tripController.tourDetail.value.itinerary!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (_, index) {
                      final item =
                          tripController.tourDetail.value.itinerary![index];
                      return ItineraryDayCard(
                        day: " Day ${item.day}",
                        title: "${item.title}",
                        itinerary: item,
                      );
                    },
                  ),
                ],
              ),
            )
          : const SizedBox(),
    );
  }
}

// Itinerary Card with updated styling
class ItineraryDayCard extends StatelessWidget {
  final String day;
  final String title;
  final Itinerary itinerary;

  ItineraryDayCard(
      {super.key,
      required this.day,
      required this.title,
      required this.itinerary});

  TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    var isExpanded = false.obs;
    print("-------------------${itinerary.activities?[0].icon}");
    return Obx(() {
      return !isExpanded.value
          ? Container(
              height: 74,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A838BB4), // #838BB4 with 10% opacity
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        day,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.shadeBlack),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        title,
                        style: const TextStyle(
                            fontSize: 16, color: AppColors.textGrey1),
                      ),
                    ],
                  ),
                  GestureDetector(
                      onTap: () {
                        isExpanded.value = !isExpanded.value;
                      },
                      child: Icon(Icons.keyboard_arrow_down,
                          color: AppColors.textGrey1)),
                ],
              ),
            )
          : Container(
              // height: 74,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A838BB4), // #838BB4 with 10% opacity
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            day,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.shadeBlack),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            title,
                            style: const TextStyle(
                                fontSize: 16, color: AppColors.textGrey1),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          isExpanded.value = !isExpanded.value;
                        },
                        child: const Icon(Icons.keyboard_arrow_up,
                            color: AppColors.textGrey1),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  //String text, String icon_path, double lineHeight

                  ...(itinerary.activities ?? []).map(
                    (activity) => RideIconLineText(activity),
                  ),
                ],
              ),
            );
    });
  }
}

// Reviews Tab
class ReviewsTabView extends StatelessWidget {
  ReviewsTabView({super.key});

  final tripController = Get.put(TripController());

  @override
  Widget build(BuildContext context) {
    final numberOfUsersRated =
        tripController.tourDetail.value.numberOfUsersRated ?? 0;
    double averageRating = double.parse(
        tripController.tourDetail.value.averageRating!.toStringAsFixed(2));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Reviews ($numberOfUsersRated)',
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.shadeBlack),
          ),
          const SizedBox(height: 16),
          // This is a "Details card"
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(color: const Color(0xFFD1D3DB), width: 1),
            ),
            child: Row(
              children: [
                Text('$averageRating',
                    style: const TextStyle(
                        fontSize: 48, fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: List.generate(5, (index) {
                        double rating = averageRating;

                        if (index < rating.toInt()) {
                          // Full star
                          return const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 20,
                          );
                        } else if (index == rating.toInt() && rating % 1 != 0) {
                          // Half star
                          return const Icon(
                            Icons.star_half,
                            color: Colors.amber,
                            size: 20,
                          );
                        } else {
                          // Empty star
                          return const Icon(
                            Icons.star_border,
                            color: Colors.amber,
                            size: 20,
                          );
                        }
                      }),
                    ),
                    const SizedBox(height: 4),
                    Text(
                        numberOfUsersRated > 1
                            ? "Based on $numberOfUsersRated  Reviews"
                            : 'Based on $numberOfUsersRated  Review',
                        style: const TextStyle(
                            color: AppColors.textGrey1, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return _buildReviewCard(
                  tripController.tourDetail.value.reviews![index]);
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 16);
            },
            itemCount: tripController.tourDetail.value.reviews!.length,
          ),
        ],
      ),
    );
  }
}

// Review Card with updated styling
Widget _buildReviewCard(Review review) {
  return Container(
    padding: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1A838BB4),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFFE8ECEA),
                  child: Text(review.reviewerName!.substring(0, 1),
                      style: TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.reviewerName!,
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: AppColors.shadeBlack)),
                    Text(review.addedAt!,
                        style: TextStyle(
                            color: AppColors.textGrey1, fontSize: 12)),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 20),
                SizedBox(width: 4),
                Text('${review.rating!}',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.shadeBlack)),
              ],
            )
          ],
        ),
        const SizedBox(height: 16),
        Text(
          review.message!,
          style: const TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: AppColors.textGrey1,
              height: 20.0 / 14.0),
        ),
      ],
    ),
  );
}

class ExperienceInclusions extends StatelessWidget {
  const ExperienceInclusions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top heading
            Text(
              "What's Included In This Experience?",
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 18,
                height: 24 / 18,
                color: AppColors.shadeBlack,
              ),
            ),
            const SizedBox(height: 16),
            // Inclusions heading
            Text(
              "Inclusions",
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                height: 24 / 16,
                color: Color(0xFF198F51),
              ),
            ),
            const SizedBox(height: 12),
            // Inclusions list
            ...[
              "4 nights stay in Paris with breakfast",
              "Paris Hop-On Hop-Off Bus Tour - Paris Hop-On Hop-Off Tootbus Tour (24 hours) and ticket",
              "Disneyland Paris Tickets - 1 Day and 1 Park Tickets (Undated) and ticket",
              "Palace Of Versailles And Gardens Full Access Tickets and ticket",
              "Eiffel Tower Second Floor Tickets and ticket",
              "Louvre Museum Tickets, Paris and ticket",
              "Airport transfer from Charles de Gaulle International Airport to Deluxe Hotel",
              "Daily Breakfast",
            ].map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Color(0xFF198F51),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 20 / 14,
                          color: AppColors.textGrey1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Exclusions heading
            Text(
              "Exclusions",
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                height: 24 / 16,
                color: Color(0xFFE04435),
              ),
            ),
            const SizedBox(height: 12),
            // Exclusions list
            ...[
              "Expenses of a personal nature.",
              "Meals not mentioned in the itinerary or inclusions",
            ].map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFFE04435),
                          width: 0.88,
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 12,
                        color: Color(0xFFE04435),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 20 / 14,
                          color: AppColors.textGrey1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
