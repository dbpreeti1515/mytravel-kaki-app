import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_travel_kaki_app/features/booking_history/controller/booking_history_controller.dart';
import 'package:my_travel_kaki_app/features/booking_history/models/booking_detail_model.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:flutter/services.dart';

// ExpandableGuestCard widget
class ExpandableGuestCard extends StatelessWidget {
  final int index;
  final bool isRemove;
  final Guest guest;
  final BookingHistoryController controller =
      Get.put(BookingHistoryController());

  ExpandableGuestCard({
    super.key,
    required this.index,
    required this.guest,
    this.isRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () => controller.toggleExpansion(index),
      child: Container(
        margin: EdgeInsets.only(bottom: h * 0.015),
        padding:
            EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.015),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha((.15 * 255).round()),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Obx(() {
              final isExpanded = controller.isExpandedList[index];
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppTextPoppins(
                    text: "Traveler ${index + 1}",
                    fontSize: w * 0.04,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: w * 0.07,
                    color: AppColors.black,
                  ),
                ],
              );
            }),

            // Collapsed or Expanded details
            Obx(() {
              final isExpanded = controller.isExpandedList[index];

              if (!isExpanded) {
                return Padding(
                  padding: EdgeInsets.only(top: h * 0.01),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppTextInter(
                          text: guest.name ?? 'N/A',
                          fontSize: AppSizer.fontSize14,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      AppTextInter(
                        text: "Age: ${guest.age ?? 'N/A'}",
                        fontSize: AppSizer.fontSize14,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                );
              }

              return Column(
                children: [
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Name",
                      TextEditingController(text: guest.name ?? ''),
                      isReadOnly: true),
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Passport number",
                      TextEditingController(text: guest.passportNumber ?? ''),
                      isReadOnly: true),
                  SizedBox(height: h * 0.015),
                  buildInputField(context, "Age",
                      TextEditingController(text: guest.age?.toString() ?? ''),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      textInputAction: TextInputAction.done,
                      showDoneSuffix: true,
                      isReadOnly: true),
                  SizedBox(height: h * 0.015),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

Widget buildInputField(
  BuildContext context,
  String label,
  TextEditingController? controller, {
  TextInputType keyboardType = TextInputType.text,
  String? filledvalue,
  bool isReadOnly = false,
  Function(String)? onChanged,
  TextInputAction? textInputAction,
  List<TextInputFormatter>? inputFormatters,
  bool showDoneSuffix = false,
  String? Function(String?)? validator,
}) {
  final w = MediaQuery.of(context).size.width;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      RichText(
        text: TextSpan(
          text: label,
          style: GoogleFonts.poppins(
            fontSize: w * 0.035,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
          children: [
            TextSpan(
              text: " *",
              style: TextStyle(
                color: AppColors.redColor,
                fontSize: w * 0.035,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 6),
      TextFormField(
        readOnly: isReadOnly,
        controller: controller,
        onChanged: onChanged,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        inputFormatters: inputFormatters,
        validator: validator,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          suffixIcon: showDoneSuffix
              ? IconButton(
                  icon: const Icon(Icons.check_circle_outline,
                      color: AppColors.primary),
                  onPressed: () => FocusScope.of(context).unfocus(),
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    ],
  );
}

// Widget buildInputField(
//   BuildContext context,
//   String label,
//   TextEditingController? controller, {
//   TextInputType keyboardType = TextInputType.text,
//   String? filledvalue,
//   bool isReadOnly = false,
//   Function(String)? onChanged,
//   String? Function(String?)? validator,
// }) {
//   final w = MediaQuery.of(context).size.width;
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       AppTextPoppins(
//         text: "$label *",
//         fontSize: w * 0.035,
//         fontWeight: FontWeight.w500,
//         color: AppColors.black,
//       ),
//       const SizedBox(height: 6),
//       TextFormField(
//         readOnly: isReadOnly,
//         controller: controller,
//         onChanged: onChanged,
//         keyboardType: keyboardType,
//         validator: validator,
//         decoration: InputDecoration(
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//       ),
//     ],
//   );
// }
