import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';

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
      validator: widget.validator,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.title != null
                ? AppTextPoppins(
                    text: widget.title.toString(),
                    fontWeight: FontWeight.w500,
                    fontSize: mq.width * 0.036,
                  )
                : SizedBox.shrink(),
            SizedBox(height: mq.width * .025),
            GestureDetector(
              onTap: widget.controller.toggleDropdown,
              child: Obx(
                () => Container(
                  width: widget.buttonWidth,
                  padding: EdgeInsets.symmetric(
                    vertical: mq.width * .035,
                    horizontal: mq.width * .05,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(mq.width * .035),
                    border: Border.all(
                      color: AppColors.textGrey,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppTextPoppins(
                        text: widget.controller.valueSelected.value.isEmpty
                            ? widget.hintText
                            : widget.controller.valueSelected.value,
                        color: AppColors.greyColor,
                        fontSize: mq.width * .04,
                        fontWeight: FontWeight.w500,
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
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            Obx(
              () => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                height: widget.controller.isOpen.value
                    ? (widget.listOfItems.length * widget.buttonHeight)
                        .clamp(0.0, mq.height * 0.4)
                    : 0,
                child: widget.controller.isOpen.value
                    ? Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(mq.width * .04),
                            bottomRight: Radius.circular(mq.width * .04),
                          ),
                          border: Border.all(color: AppColors.textGrey),
                        ),
                        child: Scrollbar(
                          child: ListView.builder(
                            itemCount: widget.listOfItems.length,
                            itemExtent: widget.buttonHeight,
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              final option = widget.listOfItems[index];
                              return InkWell(
                                onTap: () {
                                  field.didChange(option);
                                  widget.controller.selectOption(option);
                                  widget.controller.toggleDropdown();

                                  // Call external callback
                                  widget.onChanged?.call(option);

                                  // Optional: handle nationality-specific logic
                                  if (widget.title == 'Nationality') {
                                    final profileController =
                                        Get.find<CreateProfileController>();
                                    profileController.selectNationality(option);
                                    // widget.controller.toggleDropdown();
                                  }
                                },
                                child: Container(
                                  width: widget.buttonWidth,
                                  height: widget.buttonHeight,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: AppColors.textGrey,
                                      ),
                                    ),
                                  ),
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.symmetric(
                                    vertical: mq.width * .01,
                                    horizontal: mq.height * .015,
                                  ),
                                  child: AppTextPoppins(
                                    text: option,
                                    color: AppColors.greyColor,
                                    fontSize: mq.width * .04,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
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
