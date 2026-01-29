import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';

class CustomExpandedDropdown extends StatefulWidget {
  final DropdownController controller;
  final String hintText;
  final String? title;
  final double buttonWidth;
  final double buttonHeight;
  final List<String> listOfItems;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged; // <-- add this

  const CustomExpandedDropdown({
    super.key,
    required this.controller,
    required this.buttonWidth,
    required this.buttonHeight,
    this.hintText = "Select an option",
    required this.listOfItems,
    this.title,
    this.validator,
    this.onChanged,
  });

  @override
  State<CustomExpandedDropdown> createState() => _CustomExpandedDropdownState();
}

class _CustomExpandedDropdownState extends State<CustomExpandedDropdown> {
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return FormField<String>(
      // ✅ give it the current selected value
      initialValue: widget.controller.valueSelected.value.isEmpty
          ? null
          : widget.controller.valueSelected.value,
      validator: widget.validator,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.title != null && widget.title!.isNotEmpty)
              AppTextPoppins(
                text: widget.title!,
                fontWeight: FontWeight.w500,
                fontSize: AppSizer.width * 0.036,
              ),
            const SizedBox(height: 6),
            Obx(() => InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  onTap: widget.controller.toggleDropdown,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(mq.width * .035),
                      border: Border.all(
                        color: field.hasError
                            ? AppColors.redColor
                            : AppColors.grey,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: mq.width * .035,
                            horizontal: mq.width * .05,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppTextPoppins(
                                text: widget
                                        .controller.valueSelected.value.isEmpty
                                    ? widget.hintText
                                    : widget.controller.valueSelected.value,
                                color: AppColors.black,
                                fontSize: AppSizer.fontSize14,
                                fontWeight: FontWeight.w400,
                              ),
                              Icon(
                                widget.controller.isOpen.value
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                        if (widget.controller.isOpen.value)
                          Divider(height: 1, color: AppColors.textGrey),
                        if (widget.controller.isOpen.value)
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: mq.height * 0.35,
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              itemCount: widget.listOfItems.length,
                              separatorBuilder: (_, __) => Divider(
                                  height: 1,
                                  endIndent: mq.width * 0.01,
                                  indent: mq.width * 0.01,
                                  color: AppColors.textGrey),
                              itemBuilder: (context, index) {
                                final option = widget.listOfItems[index];
                                return InkWell(
                                  onTap: () {
                                    field.didChange(
                                        option); // ✅ update FormField state
                                    widget.controller.selectOption(option);
                                    widget.controller.toggleDropdown();
                                    widget.onChanged?.call(option);

                                    if (widget.title == 'Nationality') {
                                      final profileController =
                                          Get.put(CreateProfileController());
                                      profileController
                                          .selectNationality(option);
                                    }
                                  },
                                  child: Container(
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                      vertical: mq.width * .035,
                                      horizontal: mq.width * .05,
                                    ),
                                    child: AppTextPoppins(
                                      text: option,
                                      color: AppColors.shadeBlack,
                                      fontSize: AppSizer.fontSize14,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                )),
            if (field.hasError) // ✅ show error message
              Padding(
                padding: EdgeInsets.only(
                    top: mq.width * 0.01, left: mq.width * 0.04),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(
                    color: AppColors.redColor,
                    fontSize: AppSizer.fontSize13,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class DropdownController extends GetxController {
  var isOpen = false.obs;
  var valueSelected = "".obs;
  var buttonStates = <String, bool>{}.obs;

  void toggleDropdown() {
    isOpen.value = !isOpen.value;
  }

  void closeDropdown() {
    isOpen.value = false;
  }

  void selectOption(String option) {
    buttonStates.updateAll((key, value) => false);
    buttonStates[option] = true;
    valueSelected.value = option;
  }

  void initializeButtonStates(List<String> items) {
    buttonStates.clear();
    for (var item in items) {
      buttonStates[item] = false;
    }
  }

  bool isSelected(String option) {
    return buttonStates[option] ?? false;
  }
}
