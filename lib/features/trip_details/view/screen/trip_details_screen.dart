// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
  TripDetailsScreen({super.key, required this.tripId});

  final String tripId;

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  final PageController _imageViewController = PageController();
  int _currentPage = 0;
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
    tripController.tripId.value = widget.tripId;
    tripController.getTourDetails();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _imageViewController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Animate the page view to the selected tab
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    // log("-------------------tripId : ${tripController.tripId.value} = ${widget.tripId}");
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Image slider with buttons
              Obx(
                () => !tripController.isDetailFetched.value
                    ? Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(24),
                              bottomRight: Radius.circular(24),
                            ),
                            child: tripController
                                    .tourDetail.value.images!.isEmpty
                                ? const SizedBox.shrink()
                                : SizedBox(
                                    height: 340,
                                    width: double.infinity,
                                    child: PageView.builder(
                                      controller: _imageViewController,
                                      onPageChanged: (index) {
                                        setState(() {
                                          _currentPage = index;
                                        });
                                      },
                                      itemCount: tripController
                                          .tourDetail.value.images!.length,
                                      itemBuilder: (context, index) {
                                        return Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            CacheImage(
                                              image: tripController.tourDetail
                                                  .value.images![index],
                                              isNetworkImage: true,
                                              fit: BoxFit.cover,
                                            ),
                                            Container(
                                              decoration: const BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.bottomCenter,
                                                  end: Alignment.topCenter,
                                                  colors: [
                                                    Color.fromRGBO(
                                                        32, 39, 71, 0.391),
                                                    Color.fromRGBO(
                                                        252, 243, 246, 0.1105),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _circularIconButton(Icons.arrow_back, () {
                                  Navigator.of(context).pop();
                                }),
                                _circularIconButton(
                                    Icons.file_download_outlined, () {
                                  context.push(AppRoutes.pdf_view_screen,
                                      extra:
                                          tripController.tourDetail.value.id);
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
                                  (index) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    width: _currentPage == index ? 12 : 8,
                                    height: _currentPage == index ? 12 : 8,
                                    decoration: BoxDecoration(
                                      color: _currentPage == index
                                          ? Colors.white
                                          : Colors.grey[400],
                                      shape: BoxShape.circle,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      '${tripController.tourDetail.value.averageRating!.toStringAsFixed(2)} (${tripController.tourDetail.value?.numberOfUsersRated ?? 0})',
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
                                color: const Color(0xFF727272),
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
                child: CustomTabBar(
                  selectedIndex: _selectedIndex,
                  onTap: _onTabTapped,
                ),
              ),

              Obx(() => !tripController.isDetailFetched.value
                  ? Column(
                      children: [
                        SizedBox(
                          height: height * 2,
                          child: PageView(
                            physics: NeverScrollableScrollPhysics(),
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _selectedIndex = index;
                              });
                            },
                            children: [
                              const AboutTabView(),
                              ItineraryTabView(),
                              ReviewsTabView(),
                            ],
                          ),
                        ),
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

              // 2. PAGE VIEW FOR TAB CONTENT
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(() {
        return !tripController.isDetailFetched.value
            ? Container(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04, vertical: height * 0.01),
                height: height * 0.1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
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
                                  "\$${tripController.tourDetail.value.price!}",
                              fontSize: AppSizer.fontSize12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textGrey,
                              textDecoration: TextDecoration.lineThrough,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            AppTextPoppins(
                              text:
                                  "\$${tripController.tourDetail.value.discountedPrice!}",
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
                    CustomeButton(
                      text: "Book Now!",
                      onPressed: () {
                        tripController.addAndUpdateCart(widget.tripId, context);
                        // context.pushNamed(RouteConstants.tripContactInfo,
                        //     extra: widget.tripId);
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

  Widget _buildTabItem(
      {required int index, required IconData icon, required String text}) {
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
    final activeTextStyle = const TextStyle(
        fontWeight: FontWeight.w500, fontSize: 14, color: Colors.white);

    // Inactive text style
    final inactiveTextStyle = const TextStyle(
        fontWeight: FontWeight.w500, fontSize: 14, color: Color(0xFF1F2937));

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
              Icon(icon,
                  size: 18,
                  color: isSelected ? Colors.white : inactiveTextStyle.color),
              const SizedBox(width: 8),
              Text(text,
                  style: isSelected ? activeTextStyle : inactiveTextStyle),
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
      color: Color(0xFF3F3F3F),
      height: 24.0 / 16.0);
  final TextStyle subTextStyle = const TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: Color(0xFF727272),
      height: 20.0 / 14.0);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final longText =
        tripController.tourDetail.value.about ?? 'Description UnAvailable';
    final shortText =
        longText.length > 100 ? '${longText.substring(0, 70)}...' : longText;

    // final date = tripController.tourDetail.value.availableSlot;
    // final time = '11:00 AM - 1:00 PM';
    // final description = 'Book For a Private group';
    // final originalPrice = '\$1,200';
    // final discountedPrice = '\$1,050';

    return Obx(() {
      return !tripController.isDetailFetched.value
          ? ListView(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // This is the "Details card"
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                            color: const Color(0xFFD1D3DB), width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Trip Highlights', style: headTextStyle),
                          const SizedBox(height: 8),
                          // AnimatedSize provides the smooth expansion effect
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
                                          // GestureRecognizer makes the specific text span tappable
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              setState(() {
                                                _isExpanded = !_isExpanded;
                                              });
                                            },
                                        )
                                      : TextSpan(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Language',
                            style: TextStyle(
                              color: Color(0xFF3F3F3F),
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tripController.tourDetail.value.languages == null
                                ? ''
                                : tripController.tourDetail.value.languages!
                                    .join(', '),
                            style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFFDA7F03),
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),

                    // Inclusions & Exclusions section
                    Column(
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
                              color: Color(0xFF3F3F3F),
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
                          ...tripController.tourDetail.value.inclusion!.map(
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
                                        color: Color(0xFF727272),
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
                          ...tripController.tourDetail.value.exclusion!.map(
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
                                        color: Color(0xFF727272),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(
                            height: 8,
                          ),
                          // SingleChildScrollView(
                          //   scrollDirection: Axis.horizontal,
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //     children: List.generate(3, (index) {
                          //       return Container(
                          //         width: width * 0.6,
                          //         margin: EdgeInsets.symmetric(horizontal: width * 0.01),
                          //         padding: EdgeInsets.all(16.0),
                          //         decoration: BoxDecoration(
                          //           color: Colors.white,
                          //           borderRadius: BorderRadius.circular(15),
                          //           border: Border.all(
                          //               color: AppColors.containerLightGreyBorder),
                          //         ),
                          //         child: Column(
                          //           crossAxisAlignment: CrossAxisAlignment.start,
                          //           children: [
                          //             // Date
                          //             AppTextPoppins(
                          //               text: date,
                          //               fontSize: AppSizer.fontSize14,
                          //               fontWeight: FontWeight.w600,
                          //               color: AppColors.primary,
                          //             ),
                          //             SizedBox(height: 2),
                          //
                          //             // Time
                          //             AppTextPoppins(
                          //               text: time,
                          //               fontSize: AppSizer.fontSize12,
                          //               color: Colors.black87,
                          //             ),
                          //             SizedBox(height: 2),
                          //
                          //             // Description
                          //             AppTextPoppins(
                          //               text: description,
                          //               fontSize: AppSizer.fontSize12,
                          //               fontWeight: FontWeight.w400,
                          //               color: Colors.black54,
                          //             ),
                          //             SizedBox(height: 12),
                          //
                          //             // Price Information
                          //             Row(
                          //               mainAxisAlignment: MainAxisAlignment.start,
                          //               children: [
                          //                 AppTextPoppins(
                          //                   text: 'From ',
                          //                   fontSize: AppSizer.fontSize12,
                          //                   fontWeight: FontWeight.w400,
                          //                   color: Colors.black54,
                          //                 ),
                          //                 AppTextPoppins(
                          //                   text: originalPrice,
                          //                   fontSize: AppSizer.fontSize14,
                          //                   fontWeight: FontWeight.w400,
                          //                   textDecoration: TextDecoration.lineThrough,
                          //                   color: Colors.grey,
                          //                 ),
                          //                 SizedBox(width: 8),
                          //                 AppTextPoppins(
                          //                   text: discountedPrice,
                          //                   fontSize: AppSizer.fontSize12,
                          //                   fontWeight: FontWeight.w600,
                          //                   color: AppColors.primary,
                          //                 ),
                          //                 SizedBox(width: 4),
                          //                 AppTextPoppins(
                          //                   text: 'per person',
                          //                   fontSize: AppSizer.fontSize12,
                          //                   fontWeight: FontWeight.w400,
                          //                   color: Colors.black54,
                          //                 ),
                          //               ],
                          //             ),
                          //           ],
                          //         ),
                          //       );
                          //     }),
                          //   ),
                          // )

                          tripController
                                  .tourDetail.value.availableSlot!.isNotEmpty
                              ? SizedBox(
                                  height: AppSizer.height * 0.17,
                                  child: ListView.separated(
                                      padding:
                                          EdgeInsets.only(right: width * 0.03),
                                      scrollDirection: Axis.horizontal,
                                      itemCount: tripController.tourDetail.value
                                          .availableSlot!.length,
                                      separatorBuilder: (_, __) => SizedBox(
                                            width: width * 0.02,
                                          ),
                                      itemBuilder: (_, index) {
                                        final availableSlot = tripController
                                            .tourDetail
                                            .value
                                            .availableSlot![index];

                                        // print("--------------------^^^^^^^^^^^^^^ $availableSlot");

                                        final date =
                                            availableSlot.date ?? 'N/A';
                                        final time =
                                            '${availableSlot.reportingTime ?? 'N/A'} - ${availableSlot.departureTime ?? 'N/A'}';
                                        final description =
                                            'Slot available: ${availableSlot.totalSlots ?? 'N/A'}';
                                        final originalPrice =
                                            '${availableSlot.price ?? 0}';
                                        final discountedPrice =
                                            '${availableSlot.discountedPrice ?? 0}';
                                        return GestureDetector(
                                          onTap: () {
                                            tripController.selectedSlotId
                                                .value = availableSlot.id!;
                                          },
                                          child: Obx(
                                            () => Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.65,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.01),
                                                padding: EdgeInsets.all(16.0),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  border: Border.all(
                                                      color: availableSlot.id ==
                                                              tripController
                                                                  .selectedSlotId
                                                                  .value
                                                          ? AppColors.primary
                                                          : AppColors
                                                              .containerLightGreyBorder),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Date
                                                    AppTextPoppins(
                                                      text: date,
                                                      fontSize:
                                                          AppSizer.fontSize14,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: AppColors.primary,
                                                    ),
                                                    SizedBox(height: 2),

                                                    // Time
                                                    AppTextPoppins(
                                                      text: time,
                                                      fontSize:
                                                          AppSizer.fontSize12,
                                                      color: Colors.black87,
                                                    ),
                                                    SizedBox(height: 2),

                                                    // Description
                                                    AppTextPoppins(
                                                      text: description,
                                                      fontSize:
                                                          AppSizer.fontSize12,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black54,
                                                    ),
                                                    SizedBox(height: 12),

                                                    // Price Information
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        AppTextPoppins(
                                                          text: 'From ',
                                                          fontSize: AppSizer
                                                              .fontSize12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: Colors.black54,
                                                        ),
                                                        AppTextPoppins(
                                                          text: originalPrice,
                                                          fontSize: AppSizer
                                                              .fontSize14,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          textDecoration:
                                                              TextDecoration
                                                                  .lineThrough,
                                                          color: Colors.grey,
                                                        ),
                                                        SizedBox(width: 8),
                                                        AppTextPoppins(
                                                          text: discountedPrice,
                                                          fontSize: AppSizer
                                                              .fontSize12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color:
                                                              AppColors.primary,
                                                        ),
                                                        SizedBox(width: 4),
                                                        AppTextPoppins(
                                                          text: 'per person',
                                                          fontSize: AppSizer
                                                              .fontSize12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          color: Colors.black54,
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                )),
                                          ),
                                        );
                                      }))
                              : SizedBox(
                                  child: Center(
                                      child: Text("No Slots Available"))),
                        ])
                  ],
                ),
              ],
            )
          : SizedBox();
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
          ? ListView(
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              children: [
                ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: tripController.tourDetail.value.itinerary!.length,
                  separatorBuilder: (_, __) => SizedBox(height: 16),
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
            )
          : SizedBox(),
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

    // final textArriveDetails = itinerary.description ?? "Description not available";
    //
    // final textPickupDetails = "Picking you up at 7:00 ";
    // final textBusDetails = "Hop-on-hop-off bus tour starts at 8:00";
    // final textLocation = "Louvre Museum at 12:00";
    // final textLocation2 = "Eiffel Tower visit at 17:00 ";
    // final textLocation3 = "Seine River and its bridges at 19:00";
    // final textPickupDetails2 = "Picking you up at 21:00 ";
    // final textTips =
    //     "Tips: Lunch and dinner are not included and will be at your own expense.";
    // final textDinner = "Our suggestion for dinner at 21:30";
    // // final pickupDetails3 = "Picking you up at 23:30 ";
    // // final arriveDetails = "Arrive at the hotel at 12:00";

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
                            color: Color(0xFF3F3F3F)),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        title,
                        style: const TextStyle(
                            fontSize: 16, color: Color(0xFF727272)),
                      ),
                    ],
                  ),
                  GestureDetector(
                      onTap: () {
                        isExpanded.value = !isExpanded.value;
                      },
                      child: Icon(Icons.keyboard_arrow_down,
                          color: Color(0xFF727272))),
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
                                color: Color(0xFF3F3F3F)),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            title,
                            style: const TextStyle(
                                fontSize: 16, color: Color(0xFF727272)),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          isExpanded.value = !isExpanded.value;
                        },
                        child: const Icon(Icons.keyboard_arrow_up,
                            color: Color(0xFF727272)),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  //String text, String icon_path, double lineHeight

                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: itinerary.activities?.length! ?? 0,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 0),
                    itemBuilder: (context, index) {
                      final activity = itinerary.activities?[index];
                      return RideIconLineText(activity!);
                    },
                  ),

                  // RideIconLineText(textPickupDetails, AppSvgs.ic_card_ride),
                  // RideIconLineText(textBusDetails, AppSvgs.ic_train_ride),
                  // RideIconLineTextImage(textLocation, AppSvgs.ic_location_trip,
                  //     "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  // RideIconLineTextImage(textLocation2, AppSvgs.ic_location_trip,
                  //     "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  // RideIconLineTextImage(textLocation3, AppSvgs.ic_location_trip,
                  //     "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  // RideIconLineText(textPickupDetails2, AppSvgs.ic_card_ride),
                  // RideIconLineText(textTips, AppSvgs.ic_info),
                  // RideIconLineText(textDinner, AppSvgs.ic_dinner),
                  // RideIconLineText(textPickupDetails2, AppSvgs.ic_card_ride),
                  // RideIconLineText(textArriveDetails, AppSvgs.ic_info),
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
        tripController.tourDetail.value?.numberOfUsersRated ?? 0;
    double averageRating = double.parse(tripController
            .tourDetail.value!.averageRating!
            .toStringAsFixed(2)) ??
        0;

    return ListView(
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      children: [
        Text(
          'All Reviews ($numberOfUsersRated)',
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3F3F3F)),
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
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(5, (index) {
                      double rating = averageRating;

                      if (index < rating.toInt()) {
                        // Full star
                        return Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 20,
                        );
                      } else if (index == rating.toInt() && rating % 1 != 0) {
                        // Half star
                        return Icon(
                          Icons.star_half,
                          color: Colors.amber,
                          size: 20,
                        );
                      } else {
                        // Empty star
                        return Icon(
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
                      style: TextStyle(color: Color(0xFF727272), fontSize: 12)),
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
                tripController.tourDetail.value!.reviews![index]);
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 16);
          },
          itemCount: tripController.tourDetail.value!.reviews!.length,
        ),
      ],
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
                            color: Color(0xFF3F3F3F))),
                    Text(review.addedAt!,
                        style:
                            TextStyle(color: Color(0xFF727272), fontSize: 12)),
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
                        color: Color(0xFF3F3F3F))),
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
              color: Color(0xFF727272),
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
                color: Color(0xFF3F3F3F),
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
                          color: Color(0xFF727272),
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
                          color: Color(0xFF727272),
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
