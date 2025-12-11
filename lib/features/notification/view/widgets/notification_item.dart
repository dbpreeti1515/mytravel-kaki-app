import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/formatters/formatter.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';

class NotificationItem extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final bool isRead;

  const NotificationItem({
    super.key,
    required this.title,
    required this.message,
    required this.time,
    this.isRead = true,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final backgroundColor = isRead
        ? Colors.transparent
        : AppColors.ornageColor.withAlpha((0.15 * 255).round());

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      padding: EdgeInsets.symmetric(
        vertical: width * 0.035,
        horizontal: width * 0.03,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(AppSvgs.notificationIcon, height: height * 0.06),
              SizedBox(width: width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextPoppins(
                      text: title,
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                    SizedBox(height: height * 0.005),
                    AppTextPoppins(
                      text: message,
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textGrey,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          AppTextPoppins(
            text: TFormatter.getFormattedTime(time),
            fontSize: width * 0.030,
            color: Colors.grey.shade600,
          ),
        ],
      ),
    );
  }
}
