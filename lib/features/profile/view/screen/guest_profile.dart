import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/profile_screen.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/custom_button.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class GuestProfileView extends StatelessWidget {
  const GuestProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    final controller = Get.put(EditProfileController());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.08),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.04),
            AppTextPoppins(
              text: "You’re just one step away!",
              fontSize: width * 0.055,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
              color: AppColors.primary,
            ),
            SizedBox(height: height * 0.02),
            AppTextInter(
              text:
                  "Create an account to unlock all features and start your journey with us.",
              fontSize: width * 0.038,
              color: AppColors.textGrey,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.04),
            _buildFeatureItem(
                context, Icons.favorite_border, "Book favorite tours"),
            _buildFeatureItem(
                context, Icons.tour_outlined, "Customize travel Preferences"),
            _buildFeatureItem(
                context, Icons.assignment_outlined, "Manage bookings"),
            _buildFeatureItem(
                context, Icons.payment_outlined, " Easy and secure payments"),
            SizedBox(height: height * 0.05),
            CustomeButton(
              text: "Get started (Signup/Login)",
              onPressed: () {
                controller.logOutAccount(context, isGuest: true);
              },
              borderRadius: width * .035,
              textSize: width * .036,
              buttonHeight: height * .06,
            ),
            SizedBox(height: height * 0.02),
            MenuTile(
              height: height * .06,
              item: ProfileItemModel(
                  icon: AppSvgs.bookIcon,
                  label: "Terms and Conditions",
                  onTap: () {
                    context.pushNamed(RouteConstants.termsNConditon);
                  }),
            ),
            SizedBox(height: height * 0.02),
            MenuTile(
              height: height * .06,
              item: ProfileItemModel(
                  icon: AppSvgs.lockIcon,
                  label: "Privacy Policy",
                  onTap: () {
                    context.pushNamed(RouteConstants.privacyPolicy);
                  }),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, IconData icon, String label) {
    final double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          SizedBox(width: 16),
          AppTextInter(
            text: label,
            fontSize: width * 0.038,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }
}
