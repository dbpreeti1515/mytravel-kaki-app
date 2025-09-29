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
      this.hintText});
  final String? label;
  final String? hintText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Color? borderColor;
  final int? maxLines;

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
          isBorder: true,
          controller: controller,
          maxLines: maxLines ?? 1,
          hintText: hintText,
          keyboardType: keyboardType ?? TextInputType.text,
          validator: validator ?? Validator.nullValidator,
          textSize: AppSizer.fontSize14,
          borderColor: borderColor,
          // contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          //border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ],
    );
  }
}

// class CustomDropDown2 extends StatelessWidget {
//   CustomDropDown2({
//     super.key,
//     required this.listOfItems,
//     required this.title,
//     this.hintText = "Select an option",
//   });

//   final List<String> listOfItems;
//   final String title;
//   final String hintText;

//   final RxnString selectedItem = RxnString(null);

//   @override
//   Widget build(BuildContext context) {
//     final double width = MediaQuery.of(context).size.width;

//     return Obx(() {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//                 fontWeight: FontWeight.w500, fontSize: AppSizer.fontSize15),
//           ),
//           SizedBox(height: width * .02),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               border: Border.all(
//                 width: width * 0.0035,
//                 color: AppColors.black.withAlpha((0.5 * 255).round()),
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: DropdownButton<String>(
//               isExpanded: true,
//               icon: const Icon(Icons.keyboard_arrow_down_rounded),
//               value: selectedItem.value,
//               underline: const SizedBox(),

//               // Show hint when value is null
//               hint: AppTextPoppins(
//                 text: hintText,
//                 fontWeight: FontWeight.w500,
//                 fontSize: width * 0.036,
//                 color: AppColors.grey,
//               ),
//               items: listOfItems
//                   .map(
//                     (option) => DropdownMenuItem<String>(
//                       value: option,
//                       child: Text(option),
//                     ),
//                   )
//                   .toList(),
//               onChanged: (value) {
//                 if (value != null) {
//                   selectedItem.value = value;
//                 }
//               },
//             ),
//           ),
//         ],
//       );
//     });
//   }
// }
