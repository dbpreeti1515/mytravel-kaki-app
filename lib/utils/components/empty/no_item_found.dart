import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../buttons/app_button.dart';
import '../text/app_text.dart';

class NoItemsFound extends StatelessWidget {
  final String? title, subTitle, image;
  final double? spacing, imgSize, spacingBWItems;
  final VoidCallback? onTap;
  const NoItemsFound({
    super.key,
    this.title,
    this.subTitle,
    this.image,
    this.spacing,
    this.imgSize,
    this.spacingBWItems,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        SizedBox(height: spacing ?? height * 0.16),
        Image.asset(
          image ?? AppImages.spotlight,
          height: imgSize ?? height * 0.16,
          width: width,
        ),
        SizedBox(height: spacingBWItems ?? height * 0.01),
        AppTextLato(
          text: title ?? "No Videos Found!",
          fontSize: width * 0.032,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        SizedBox(height: height * 0.005),
        AppTextLato(
          text: subTitle ??
              "We couldn't find any videos matching your search criteria.",
          fontSize: width * 0.028,
          fontWeight: FontWeight.w500,
          color: AppColors.white.withOpacity(0.6),
          textAlign: TextAlign.center,
          height: 1.5,
        ),
        onTap != null
            ? SizedBox(
                width: width * 0.3,
                child: AppButton(
                  borderRadiuss: 200,
                  vspacing: height * 0.01,
                  fontSize: width * 0.03,
                  text: "Try Again",
                  onTap: onTap ?? () {},
                ),
              )
            : const SizedBox()
      ],
    );
  }
}
