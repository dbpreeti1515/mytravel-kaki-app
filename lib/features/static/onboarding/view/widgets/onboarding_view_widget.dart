import 'package:flutter/material.dart';
import '../../../../../utils/components/text/app_text.dart';
import '../../../../../utils/constants/app_colors.dart';
import '../../../../../utils/constants/app_images.dart';
import '../../../../../utils/constants/app_sizes.dart';

class OnboradingView extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  const OnboradingView({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SizedBox(
        height: height,
        width: width,
        child: Stack(
          children: [
            Positioned(
              top: height * 0.2,
              left: width * 0.1,
              child: Image.asset(image),
            ),
            Positioned(
              top: height * 0.75,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextMerriweather(
                      text: title,
                      fontSize: AppSizer.fontSize28,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: height * 0.01),
                    SizedBox(
                      width: width * 0.8,
                      child: AppTextLato(
                        text: subtitle,
                        fontSize: AppSizer.fontSize15,
                        color: Colors.black.withOpacity(0.6),
                        maxLines: 3,
                        height: 1.6,
                        fontWeight: FontWeight.w600,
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
