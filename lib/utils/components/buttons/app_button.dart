import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../../constants/app_sizes.dart';
import '../text/app_text.dart';

class AppButton extends StatelessWidget {
  final double? vspacing, hspacing, width;
  final double? fontSize, borderRadiuss;
  final Color? buttonColor, fontColor;
  final String text;
  final VoidCallback onTap;
  final FontWeight? fontWeight;
  final bool? isLoading; // Add a loading state
  const AppButton({
    super.key,
    this.vspacing,
    this.hspacing,
    this.width,
    required this.text,
    this.fontSize,
    this.buttonColor,
    this.fontColor,
    required this.onTap,
    this.borderRadiuss,
    this.fontWeight,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: isLoading! ? null : onTap,
      child: Container(
        width: this.width ?? double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: vspacing ?? height * 0.012,
          horizontal: hspacing ?? width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadiuss ?? 100),
          color: !isLoading!
              ? buttonColor ?? AppColors.yellow
              : AppColors.yellow.withOpacity(0.5),
        ),
        child: Center(
          child: isLoading!
              ? SizedBox(
                  height: width * 0.065,
                  width: width * 0.065,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      fontColor ?? Colors.black,
                    ),
                  ),
                )
              : AppTextPoppins(
                  text: text,
                  fontSize: fontSize ?? AppSizer.fontSize15,
                  fontWeight: fontWeight ?? FontWeight.w600,
                  color: fontColor ?? Colors.black,
                ),
        ),
      ),
    );
  }
}

class AppWheelButton extends StatelessWidget {
  final double? vspacing, hspacing, width;
  final double? fontSize, borderRadiuss;
  final Color? buttonColor, fontColor;
  final String text;
  final VoidCallback onTap;
  final FontWeight? fontWeight;
  final bool? isLoading; // Add a loading state
  const AppWheelButton({
    super.key,
    this.vspacing,
    this.hspacing,
    this.width,
    required this.text,
    this.fontSize,
    this.buttonColor,
    this.fontColor,
    required this.onTap,
    this.borderRadiuss,
    this.fontWeight,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: isLoading! ? null : onTap,
      child: Container(
        width: this.width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadiuss ?? 100),
          color: !isLoading!
              ? buttonColor ?? AppColors.yellow
              : AppColors.yellow.withOpacity(0.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                isLoading!
                    ? SizedBox(width: width * 0.01)
                    : SizedBox(width: width * 0.07),
                isLoading!
                    ? SizedBox(
                        height: width * 0.077,
                        width: width * 0.077,
                        child: const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.black,
                          ),
                        ),
                      )
                    : AppTextLato(
                        text: text,
                        fontSize: fontSize ?? AppSizer.fontSize16,
                        fontWeight: fontWeight ?? FontWeight.bold,
                        color: fontColor ?? Colors.black,
                      ),
              ],
            ),
            Image.asset(
              AppImages.wheel,
              height: height * 0.048,
              fit: BoxFit.cover,
            )
          ],
        ),
      ),
    );
  }
}

class CustomBorderButton extends StatelessWidget {
  final double? vspacing;
  final double? hspacing;
  final String text;
  final double? fontSize;
  final Color? borderColor;
  final Color? fontColor;
  final VoidCallback onTap;
  final double? borderRadiuss;
  final FontWeight? fontWeight;
  const CustomBorderButton({
    super.key,
    this.vspacing,
    this.hspacing,
    required this.text,
    this.fontSize,
    this.borderColor,
    this.fontColor,
    required this.onTap,
    this.borderRadiuss,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: vspacing ?? height * 0.02,
          horizontal: hspacing ?? width * 0.02,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadiuss ?? 4),
          border: Border.all(
            color: borderColor ?? AppColors.redColor.withOpacity(0.4),
          ),
        ),
        child: Center(
          child: AppTextLato(
            text: text,
            fontSize: fontSize ?? width * 0.036,
            fontWeight: fontWeight ?? FontWeight.w600,
            color: fontColor ?? AppColors.redColor,
          ),
        ),
      ),
    );
  }
}
