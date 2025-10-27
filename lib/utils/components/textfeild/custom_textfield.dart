import 'package:flutter/material.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../validators/validators.dart';
import '../text/app_text.dart';
import 'app_textfeild.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      this.maxLines,
      this.label,
      required this.controller,
      this.keyboardType,
      this.validator,
      this.borderColor,
      this.hintText,
      this.suffixIcon,
      this.readOnly});
  final String? label;
  final String? hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Color? borderColor;
  final int? maxLines;
  final Widget? suffixIcon;
  final bool? readOnly;
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label != null
            ? AppTextPoppins(
                text: label!,
                fontWeight: FontWeight.w500,
                fontSize: width * 0.036,
              )
            : SizedBox(),
        SizedBox(height: height * 0.001),
        AppTextField(
            isReadOnly: readOnly ?? false,
            isBorder: true,
            controller: controller,
            maxLines: maxLines ?? 1,
            hintText: hintText,
            keyboardType: keyboardType ?? TextInputType.text,
            validator: validator ?? Validator.nullValidator,
            textSize: AppSizer.fontSize14,
            borderColor: borderColor,
            suffixIcon: suffixIcon
            // contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            //border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
      ],
    );
  }
}
