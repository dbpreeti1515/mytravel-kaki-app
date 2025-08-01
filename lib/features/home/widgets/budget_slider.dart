import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_sizes.dart';

Widget buildRangeSection(
  BuildContext context,
  Rx<RangeValues> rangeValues,
  TextEditingController minController,
  TextEditingController maxController, {
  required String unit,
  required double minRange,
  required double maxRange,
}) {
  // final width = MediaQuery.of(context).size.width;
  // final height = MediaQuery.of(context).size.height;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Obx(() => SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: Colors.grey.shade300,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.2),
              valueIndicatorColor: AppColors.primary,
              valueIndicatorTextStyle: const TextStyle(color: Colors.white),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
              valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
            ),
            child: RangeSlider(
              values: rangeValues.value,
              min: minRange,
              max: maxRange,
              divisions: (maxRange - minRange).toInt(),
              labels: RangeLabels(
                '${rangeValues.value.start.toStringAsFixed(0)} $unit',
                '${rangeValues.value.end.toStringAsFixed(0)} $unit',
              ),
              onChanged: (RangeValues values) {
                rangeValues.value = values;
                minController.text = values.start.toStringAsFixed(0);
                maxController.text = values.end.toStringAsFixed(0);
              },
            ),
          )),
      // Displaying the labels below the slider
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTextPoppins(
              text: "$unit $minRange",
              color: AppColors.black,
              fontSize: AppSizer.fontSize13,
            ),
            AppTextPoppins(
              text: "$unit $maxRange",
              color: AppColors.black,
              fontSize: AppSizer.fontSize13,
            ),
          ],
        ),
      ),
    ],
  );
}
