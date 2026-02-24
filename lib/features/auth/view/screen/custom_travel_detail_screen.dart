import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/auth/controller/create_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/custom_dropdown.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_lists.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';
import '../../../../utils/components/buttons/custom_button.dart';
import '../../../../utils/components/textfeild/custom_textfield.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';

class CustomTravelDetailScreen extends StatefulWidget {
  const CustomTravelDetailScreen({super.key});

  @override
  State<CustomTravelDetailScreen> createState() =>
      _CustomTravelDetailScreenState();
}

class _CustomTravelDetailScreenState extends State<CustomTravelDetailScreen> {
  final CreateProfileController controller = Get.put(CreateProfileController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isValidationDisabled = false;

  @override
  void initState() {
    super.initState();
    getInvalidStatus();
  }

  void getInvalidStatus() async {
    final doc = await FirebaseFirestore.instance
        .collection('invalidation')
        .doc('validation')
        .get();

    setState(() {
      isValidationDisabled = doc.data()?['invalid'] ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Image.asset(
            AppImages.authBg,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          Positioned(
            top: height * 0.08,
            left: width * 0.07,
            child: GestureDetector(
              onTap: () => context.pop(),
              child: SvgPicture.asset(
                AppSvgs.backIcon,
                colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
              ),
            ),
          ),
          Positioned(
            top: height * 0.17,
            left: width * 0.07,
            child: AppTextPoppins(
              text: 'Create Your Account',
              fontSize: AppSizer.fontSize24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: height * 0.75,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: const Offset(0, -1),
                  ),
                ],
              ),
              child: AnimatedPadding(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        AppTextPoppins(
                          text: 'Enter Your Travel Information',
                          fontSize: AppSizer.fontSize16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                        AppTextPoppins(
                          text:
                              'Enter your nationality, passport information, and other essential details to get started.',
                          fontSize: AppSizer.fontSize14,
                          color: Colors.black45,
                          fontWeight: FontWeight.w500,
                        ),
                        const SizedBox(height: 30),
                        CustomExpandedDropdown(
                          validator: (value) {
                            if (isValidationDisabled) return null;
                            return Validator.nullValidator(value);
                          },
                          title: 'Nationality',
                          controller: controller.nationalityController,
                          buttonWidth: width * .9,
                          hintText: 'Select Country',
                          buttonHeight: width * .12,
                          listOfItems: AppLists.nationality,
                          onChanged: (value) {
                            controller.selectedNationality(value);
                            controller.passportController.clear();
                            controller.icPassController.clear();
                          },
                        ),
                        SizedBox(height: AppRes.height * 0.031),
                        Obx(() {
                          final isMalaysia =
                              controller.selectedNationality.value ==
                                  'Malaysia';
                          return CustomTextField(
                            validator: (value) {
                              if (isValidationDisabled) return null;
                              return isMalaysia
                                  ? Validator.validateICNumber(value)
                                  : Validator.validatePassportNumber(value);
                            },
                            hintText: isMalaysia
                                ? 'Enter your IC number'
                                : 'Enter your passport number',
                            label: isMalaysia ? 'IC Number' : 'Passport Number',
                            controller: isMalaysia
                                ? controller.icPassController
                                : controller.passportController,
                          );
                        }),
                        SizedBox(height: AppRes.height * 0.04),
                        CustomTextField(
                          validator: (value) {
                            if (isValidationDisabled) return null;
                            return Validator.validateAddress(value);
                          },
                          hintText: 'Enter your full address',
                          label: 'Address (Optional)',
                          controller: controller.addressController,
                          maxLines: 2,
                        ),
                        SizedBox(height: width * .1),
                        CustomeButton(
                          text: 'Next',
                          colour: AppColors.primary,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
    
                              context.pushNamed(RouteConstants.preferenceScreen);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
