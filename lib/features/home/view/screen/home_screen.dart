import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_svgs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    final categories = [
      {'icon': AppSvgs.allCategoryIcon, 'label': 'All'},
      {'icon': AppSvgs.luxuryIcon, 'label': 'Luxury'},
      {'icon': AppSvgs.cultureIcon, 'label': 'Culture'},
      {'icon': AppSvgs.adventureIcon, 'label': 'Adventure'},
      {'icon': AppSvgs.natureIcon, 'label': 'Nature'},
      {'icon': AppSvgs.sightseeingIcon, 'label': 'Sightseeing'},
      {'icon': AppSvgs.religiousIcon, 'label': 'Religious'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.025),

            /// App Bar - Welcome & Notification
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AppTextPoppins(
                      text: 'Welcome',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    const AppTextPoppins(
                      text: 'Kevin Khoo',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFF9900),
                    ),
                  ],
                ),
                SvgPicture.asset(
                  AppSvgs.notificationIcon,
                ),
              ],
            ),

            SizedBox(height: height * 0.03),

            /// Search Bar
            Container(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: width * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(AppSvgs.searchIcon, height: 20),
                  SizedBox(width: width * 0.03),
                  const AppTextPoppins(
                    text: 'Search',
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.025),

            /// Category Chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => SizedBox(width: width * 0.03),
                itemBuilder: (_, index) {
                  final item = categories[index];
                  final isSelected = index == 0;
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? const Color(0xFFFF9900) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          item['icon']!,
                          height: 18,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                        const SizedBox(width: 8),
                        AppTextPoppins(
                          text: item['label']!,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: height * 0.025),

            /// TODO: Add experience cards here later
          ],
        ),
      ),
    );
  }
}
