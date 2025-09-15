import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/components/textfeild/app_textfeild.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/validators/validators.dart';
import '../../../../utils/components/appbar/app_appbar.dart';
import '../../../../utils/components/buttons/app_button.dart';

class HelpSupportScreen extends StatelessWidget {
  HelpSupportScreen({super.key});
  final EditProfileController controller = Get.put(EditProfileController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Help & Support',
          )),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.04, vertical: height * 0.02),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: SvgPicture.asset(
                  AppSvgs.helpSupport,
                  height: height * 0.36,
                ),
              ),
              SizedBox(height: height * 0.02),
              AppTextPoppins(
                text: 'How can we help you ?',
                fontSize: width * 0.046,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: height * 0.03),
              Align(
                alignment: Alignment.centerLeft,
                child: AppTextPoppins(
                  text: 'Write Us :',
                  fontSize: width * 0.041,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: height * 0.01),
              AppTextField(
                isBorder: true,
                validator: Validator.nullValidator,
                controller: controller.messegeController,
                borderColor: Colors.grey,
                maxLines: 5,
                hintText:
                    'Have a question or need assistance? Our friendly support team is here to help.',
              ),
              SizedBox(height: height * 0.03),
              AppButton(
                buttonColor: AppColors.primary,
                borderRadiuss: 8,
                fontColor: Colors.white,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    // ✅ Only submit if valid
                    controller.submitHelpAndSupport(context);
                  }

                  // ProfileBottomSheets.helpAndSupportDialog(context, onTap: () {
                  //   controller.submitHelpAndSupport(context);
                  // });
                },
                text: 'Submit',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
