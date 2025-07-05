import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class NoRecentBookingWidget extends StatelessWidget {
  final double height;
  final double width;

  const NoRecentBookingWidget({
    super.key,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: height * 0.05,
        horizontal: width * 0.06,
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.01),
            SvgPicture.asset(
              AppSvgs.emptyBooking,
              width: width * 0.32,
              height: height * 0.18,
            ),
            SizedBox(height: height * 0.04),
            AppTextPoppins(
              textAlign: TextAlign.center,
              text: "No booking yet",
              maxLines: 1,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
              fontSize: width * 0.048,
            ),
          ],
        ),
      ),
    );
  }
}
