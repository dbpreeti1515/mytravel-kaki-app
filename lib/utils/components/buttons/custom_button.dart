import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../text/app_text.dart';

class CustomeButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double horizontalPadding;
  final double verticalPadding;
  final Color colour;
  final Color textColour;
  final Color? borderColor;
  final bool transparent;
  final double? borderRadius;
  final double? borderWidth;
  // final Icon? icon; // Optional icon parameter
  final double? textSize; // Optional text size parameter
  final double? buttonWidth; // Renamed to buttonWidth for clarity
  final double? buttonHeight; // Renamed to buttonHeight for clarity

  const CustomeButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.horizontalPadding = 70.0, // Default horizontal padding
    this.verticalPadding = 12.0, // Default vertical padding
    Color? colour,
    Color? textColour,
    this.borderColor,
    this.transparent = false,
    this.borderRadius, // Optional user-defined border radius
    this.borderWidth, // Optional user-defined border width
    // this.icon, // Optional icon
    this.textSize, // Optional text size
    this.buttonWidth, // Optional button width
    this.buttonHeight, // Optional button height
  })  : colour = colour ?? AppColors.primary,
        textColour = textColour ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final defaultBorderRadius = size.width * 0.02;
    final defaultBorderWidth = 2.0;

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colour,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius, // Use user-defined or default
          ),
          side: BorderSide(
            color: borderColor != null ? borderColor! : AppColors.primary,
            width: borderWidth ??
                defaultBorderWidth, // Use user-defined or default
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        minimumSize: Size(buttonWidth ?? double.infinity,
            buttonHeight ?? 50), // Default size if not provided
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextPoppins(
            text: text,
            fontSize: textSize ?? AppSizer.fontSize16,
            // Use user-defined or default text size
            color: textColour,
            fontWeight: FontWeight.w600,
          ),
          // if (icon != null) ...[
          //   SizedBox(width: 8.0), // Spacing between text and icon
          //   icon!,
          // ],
        ],
      ),
    );
  }
}

class CustomeLogOutButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double horizontalPadding;
  final double verticalPadding;
  final Color colour;
  final Color textColour;
  final bool transparent;
  final double? borderRadius;
  final double? borderWidth;
  final Widget? icon; // Optional icon parameter
  final double? textSize; // Optional text size parameter

  const CustomeLogOutButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.horizontalPadding = 70.0,
    this.verticalPadding = 12.0,
    Color? colour,
    Color? textColour,
    this.transparent = false,
    this.borderRadius, // Optional user-defined border radius
    this.borderWidth, // Optional user-defined border width
    this.icon, // Optional icon
    this.textSize, // Optional text size
  })  : colour = colour ?? AppColors.white,
        textColour = textColour ?? AppColors.redColor;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final defaultBorderRadius = size.width * 0.027;
    final defaultBorderWidth = 1.5;
    final defaultTextSize = size.width * 0.038;
    // Default text size

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colour,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            borderRadius ?? defaultBorderRadius, // Use user-defined or default
          ),
          side: BorderSide(
            color: AppColors.redColor,

            width: borderWidth ??
                defaultBorderWidth, // Use user-defined or default
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            icon!,
            SizedBox(width: AppSizer.width * 0.03),
          ],
          AppTextPoppins(
            text: text,
            fontSize: textSize ?? defaultTextSize,
            // Use user-defined or default text size
            color: textColour,
            fontWeight: FontWeight.w800,
          ),
        ],
      ),
    );
  }
}
