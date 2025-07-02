import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../validators/validators.dart';

class OtpTextField extends StatelessWidget {
  final FocusNode node;
  final TextEditingController controller;
  final Function(String) onChanged;

  const OtpTextField({
    super.key,
    required this.node,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SizedBox(
      width: width * 0.12,
      child: TextFormField(
        textAlign: TextAlign.center,
        maxLength: 1,
        cursorColor: AppColors.black,
        style: TextStyle(
          color: AppColors.black,
          fontSize: AppSizer.fontSize18,
          fontWeight: FontWeight.bold,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.zero,
          counterText: "", // Hide character counter
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.yellow,
              width: 2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.yellow,
              width: 2,
            ),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.darkYellow,
            ),
          ),
          errorText: null,
          errorStyle: TextStyle(fontSize: 0),
        ),
        focusNode: node,
        controller: controller,
        onChanged: onChanged,
        validator: Validator.nullValidator,
      ),
    );
  }
}
