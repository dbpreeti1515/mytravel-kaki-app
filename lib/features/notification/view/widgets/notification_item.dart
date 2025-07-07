import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';

class NotificationItem extends StatelessWidget {
  final String heading;
  // final String description;
  final String time;

  const NotificationItem({
    super.key,
    required this.heading,
    // required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: height * 0.02),
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        // color: theme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppSvgs.notificationIcon, height: height * 0.055),
              SizedBox(width: width * 0.03),
              SizedBox(
                width: width * 0.57,
                child: AppTextPoppins(
                  text: heading,
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
              const Spacer(),
              AppTextPoppins(
                text: time,
                fontSize: width * 0.030,
                color: Colors.grey.shade600,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
