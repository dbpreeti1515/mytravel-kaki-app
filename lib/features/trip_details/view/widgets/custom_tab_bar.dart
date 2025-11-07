import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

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
        _buildTabItem(index: 0, image: AppSvgs.aboutIcon, text: 'About'),
        const SizedBox(width: 16),
        _buildTabItem(
            index: 1, image: AppSvgs.itineraryIcon, text: 'Itinerary'),
        const SizedBox(width: 16),
        _buildTabItem(index: 2, image: AppSvgs.reviewsIcon, text: 'Reviews'),
      ],
    );
  }

  Widget _buildTabItem({
    required int index,
    required String image,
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

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: AppSizer.height * 0.06,
          decoration: isSelected ? activeDecoration : inactiveDecoration,
          padding: EdgeInsets.symmetric(horizontal: AppSizer.width * 0.02),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                image,
                width: AppSizer.width * 0.05,
                height: AppSizer.width * 0.05,
                colorFilter: ColorFilter.mode(
                  isSelected ? AppColors.white : AppColors.textGrey1,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: AppSizer.width * 0.01),
              AppTextPoppins(
                  text: text,
                  fontSize: AppSizer.fontSize14,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? AppColors.white : AppColors.textGrey1),
            ],
          ),
        ),
      ),
    );
  }
}
