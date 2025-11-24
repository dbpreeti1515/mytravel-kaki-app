import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../text/app_text.dart';

class AppButton extends StatelessWidget {
  final double? vspacing, hspacing, width;
  final double? fontSize, borderRadiuss;
  final Color? buttonColor, fontColor, borderColor;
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
    this.borderColor,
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
          borderRadius: BorderRadius.circular(borderRadiuss ?? width * .1),
          border:
              Border.all(width: 1, color: borderColor ?? Colors.transparent),
          color: !isLoading!
              ? buttonColor ?? AppColors.yellow
              : AppColors.yellow.withAlpha((0.5 * 255).round()),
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
            color:
                borderColor ?? AppColors.redColor.withAlpha((.4 * 255).round()),
          ),
        ),
        child: Center(
          child: AppTextPoppins(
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
