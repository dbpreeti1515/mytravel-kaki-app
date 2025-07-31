// ignore_for_file: must_be_immutable

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

import '../controller/trip_controller.dart';
import '../widgets/ride_icon_line_text.dart';

class TripDetailsScreen extends StatefulWidget {
  const TripDetailsScreen({super.key});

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

  final List<String> imageList = [
    'https://images.wanderon.in/gallery/new/2025/02/21/1740141415450-arc-de-triomphe.jpg',
    'https://lp-cms-production.imgix.net/2019-06/GettyImages-544837009_full.jpg',
    // add more images
    'https://images.wanderon.in/gallery/new/2025/02/21/1740141415450-arc-de-triomphe.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Image slider with buttons
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                    child: SizedBox(
                      height: 340,
                      width: double.infinity,
                      child: PageView.builder(
                        controller: _imageViewController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        itemCount: imageList.length,
                        itemBuilder: (context, index) {
                          return Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                imageList[index],
                                fit: BoxFit.cover,
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Color.fromRGBO(32, 39, 71, 0.391),
                                      Color.fromRGBO(252, 243, 246, 0.1105),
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
                        _circularIconButton(Icons.arrow_back),
                        _circularIconButton(Icons.file_download_outlined),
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
                          imageList.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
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
              ),

              // Details Section
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Agency + Rating Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'City Breaks Agency',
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
                              '4.5 (675)',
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
                    const Text(
                      'Double Dreams in Paris',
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
                      '5 Days and 4 Nights',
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
                      'Paris, France',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF727272),
                        height: 1.3,
                      ),
                    ),
                  ],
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

              Column(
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
                      children: const [
                        AboutTabView(),
                        ItineraryTabView(),
                        ReviewsTabView(),
                      ],
                    ),
                  ),
                ],
              ),

              // 2. PAGE VIEW FOR TAB CONTENT
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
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
                      text: "\$1,200",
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
                      text: "\$1050",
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
                context.pushNamed(RouteConstants.tripContactInfo);
              },
              buttonWidth: 30,
              verticalPadding: 1,
              horizontalPadding: width * 0.1,
              borderRadius: width * 0.2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _circularIconButton(IconData icon) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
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
  bool _isExpanded = false;

  final String longText =
      "Explore Paris's remarkable blend of elegance and history, where iconic landmarks stand alongside charming cafés and beautiful gardens. Begin your unforgettable adventure at the Eiffel Tower, the tallest structure in Paris and a global cultural icon. Wander through the artistic haven of Montmartre, visit the historic Notre-Dame Cathedral, and marvel at the masterpieces housed within the Louvre Museum. Each corner of Paris tells a story, inviting you to create your own.";
  final String shortText =
      "Explore Paris's remarkable blend of elegance and history, where iconic landmarks stand alongside charming cafés and beautiful gardens. Begin your unforgettable adventure at the Eiffel Tower, the tallest... ";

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

  final date = 'Mon, Apr 15';
  final time = '11:00 AM - 1:00 PM';
  final description = 'Book For a Private group';
  final originalPrice = '\$1,200';
  final discountedPrice = '\$1,050';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    // final height = MediaQuery.of(context).size.height;
    return ListView(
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
                border: Border.all(color: const Color(0xFFD1D3DB), width: 1),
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
                          TextSpan(
                            text:
                                _isExpanded ? ' Read Less...' : ' Read More...',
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
                          ),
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
                  const Text(
                    'English',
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

                SizedBox(
                  height: 8,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(3, (index) {
                      return Container(
                        width: width * 0.6,
                        margin: EdgeInsets.symmetric(horizontal: width * 0.01),
                        padding: EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                              color: AppColors.containerLightGreyBorder),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Date
                            AppTextPoppins(
                              text: date,
                              fontSize: AppSizer.fontSize14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                            SizedBox(height: 2),

                            // Time
                            AppTextPoppins(
                              text: time,
                              fontSize: AppSizer.fontSize12,
                              color: Colors.black87,
                            ),
                            SizedBox(height: 2),

                            // Description
                            AppTextPoppins(
                              text: description,
                              fontSize: AppSizer.fontSize12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black54,
                            ),
                            SizedBox(height: 12),

                            // Price Information
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                AppTextPoppins(
                                  text: 'From ',
                                  fontSize: AppSizer.fontSize12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black54,
                                ),
                                AppTextPoppins(
                                  text: originalPrice,
                                  fontSize: AppSizer.fontSize14,
                                  fontWeight: FontWeight.w400,
                                  textDecoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 8),
                                AppTextPoppins(
                                  text: discountedPrice,
                                  fontSize: AppSizer.fontSize12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                                SizedBox(width: 4),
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
                      );
                    }),
                  ),
                )
              ],
            )
          ],
        ),
      ],
    );
  }
}

// Itinerary Tab
class ItineraryTabView extends StatelessWidget {
  const ItineraryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      children: [
        ItineraryDayCard(day: 'Day 1', title: 'Daily Title'),
        SizedBox(height: 16),
        ItineraryDayCard(day: 'Day 2', title: 'Art & Culture'),
      ],
    );
  }
}

// Itinerary Card with updated styling
class ItineraryDayCard extends StatelessWidget {
  final String day;
  final String title;

  ItineraryDayCard({super.key, required this.day, required this.title});

  TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    var isExpanded = false.obs;

    final textArriveDetails =
        "Welcome to Paris! Upon arrival at the airport, get driven to your hotel. Post check-in, spend the day at your  leisure, where you can relax or explore the city on your own.";
    final textPickupDetails = "Picking you up at 7:00 ";
    final textBusDetails = "Hop-on-hop-off bus tour starts at 8:00";
    final textLocation = "Louvre Museum at 12:00";
    final textLocation2 = "Eiffel Tower visit at 17:00 ";
    final textLocation3 = "Seine River and its bridges at 19:00";
    final textPickupDetails2 = "Picking you up at 21:00 ";
    final textTips =
        "Tips: Lunch and dinner are not included and will be at your own expense.";
    final textDinner = "Our suggestion for dinner at 21:30";
    // final pickupDetails3 = "Picking you up at 23:30 ";
    // final arriveDetails = "Arrive at the hotel at 12:00";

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
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.start,
                  //   crossAxisAlignment: CrossAxisAlignment.start,
                  //   mainAxisSize: MainAxisSize.min,
                  //   children: [
                  //     Column(
                  //       children: [
                  //         SvgPicture.asset(
                  //           AppSvgs.logout_icon,
                  //           height: AppSizer.width*0.04,
                  //         ),
                  //         SizedBox(
                  //           height: AppSizer.height * 0.01,),
                  //         CustomPaint(
                  //           painter: DottedLinePainter(),
                  //           size: Size(0, dottedLineHeight+dottedOneLineHeight),
                  //         ),
                  //       ],
                  //     ),
                  //     SizedBox(
                  //       width: AppSizer.width * 0.04,
                  //     ),
                  //     SizedBox(
                  //         width: AppSizer.width * 0.7,
                  //         child: AppTextPoppins(
                  //           text:
                  //               "Welcome to Paris! Upon arrival at the airport, get driven to your hotel. Post check-in, spend the day at your  leisure, where you can relax or explore the city on your own.",
                  //           maxLines: 40,
                  //           fontSize: AppSizer.fontSize12,
                  //           color: AppColors.textGrey,
                  //         ),
                  //     ),
                  //   ],
                  // )

                  //String text, String icon_path, double lineHeight
                  RideIconLineText(textArriveDetails, AppSvgs.ic_info),
                  RideIconLineText(textPickupDetails, AppSvgs.ic_card_ride),
                  RideIconLineText(textBusDetails, AppSvgs.ic_train_ride),
                  RideIconLineTextImage(textLocation, AppSvgs.ic_location_trip,
                      "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  RideIconLineTextImage(textLocation2, AppSvgs.ic_location_trip,
                      "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  RideIconLineTextImage(textLocation3, AppSvgs.ic_location_trip,
                      "https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80"),
                  RideIconLineText(textPickupDetails2, AppSvgs.ic_card_ride),
                  RideIconLineText(textTips, AppSvgs.ic_info),
                  RideIconLineText(textDinner, AppSvgs.ic_dinner),
                  RideIconLineText(textPickupDetails2, AppSvgs.ic_card_ride),
                  RideIconLineText(textArriveDetails, AppSvgs.ic_info),
                ],
              ),
            );
    });
  }
}

// Reviews Tab
class ReviewsTabView extends StatelessWidget {
  const ReviewsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      children: [
        Text(
          'All Reviews (675)',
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
              const Text('4.5',
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(
                        5,
                        (index) => Icon(
                              index < 4 ? Icons.star : Icons.star_half,
                              color: Colors.amber,
                              size: 20,
                            )),
                  ),
                  const SizedBox(height: 4),
                  const Text('Based on 675 Reviews',
                      style: TextStyle(color: Color(0xFF727272), fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const ReviewCard(),
        const SizedBox(height: 16),
        const ReviewCard(),
      ],
    );
  }
}

// Review Card with updated styling
class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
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
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFFE8ECEA),
                    child: Text('A',
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('John',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Color(0xFF3F3F3F))),
                      Text('Oct 24, 2024',
                          style: TextStyle(
                              color: Color(0xFF727272), fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 20),
                  SizedBox(width: 4),
                  Text('4.8',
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
            "The historical sites were breathtaking, but the queues were long and it was...",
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
