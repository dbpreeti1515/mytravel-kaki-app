import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../controller/bottom_nav_controller.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final double width;

  const DashboardAppBar({
    required this.height,
    required this.width,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: height * 0.1,
      // titleSpacing: 16,
      title: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextPoppins(
                text: 'Welcome',
              ),
              AppTextInter(
                text: 'Kevin Khoo',
                color: AppColors.primary,
                fontSize: height * 0.028,
                fontWeight: FontWeight.w600,
              )
            ],
          ),
        ],
      ),
      actions: [
        Row(
          children: [
            const SizedBox(width: 12),
            InkWell(
              onTap: () {},
              child: SvgPicture.asset(AppSvgs.notificationIcon),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height * 0.1);
}
