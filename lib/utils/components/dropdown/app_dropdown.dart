import 'package:flutter/material.dart';
import '../text/app_text.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';

class AppDropdownWidget extends StatelessWidget {
  final String hintText;
  final List<DropdownMenuItem<String>>? items;
  final String? selectedItem;
  final ValueChanged<String?> onChanged;

  const AppDropdownWidget({
    super.key,
    required this.hintText,
    required this.items,
    this.selectedItem,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final borderRadius = BorderRadius.circular(8);
    return SizedBox(
      height: height * 0.055,
      child: DropdownButtonFormField<String>(
        padding: EdgeInsets.zero,
        initialValue: selectedItem,
        dropdownColor: Colors.white,
        focusColor: Colors.white,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            vertical: height * 0.01,
            horizontal: width * 0.04,
          ),
          fillColor: const Color(0xFFFCFCFC),
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: Color(0xFFEFEFEF)),
          ),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: AppColors.lightBlue),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: const BorderSide(color: Color(0xFFEFEFEF)),
          ),
        ),
        hint: Text(
          hintText,
          style: TextStyle(
            fontSize: AppSizer.fontSize13,
            color: AppColors.black.withAlpha((0.6 * 255).round()),
            fontWeight: FontWeight.w500,
          ),
        ),
        items: items!.map((item) {
          return DropdownMenuItem<String>(
            value: item.value,
            child: AppTextPoppins(
              text: item.value.toString(),
              fontSize: AppSizer.fontSize13,
              fontWeight: FontWeight.w600,
              color: AppColors.black,
            ),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
