import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import '../../../../utils/components/appbar/app_appbar.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  TermsAndConditionsScreen({super.key});
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Terms & Conditions',
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Obx(() => SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Html(
                data: controller.cmsTermAndConditionHtmlData.value,
              ),
            )),
      ),
    );
  }

  // Widget sectionTitle(String text) {
  //   return Text(
  //     text,
  //     style: TextStyle(
  //       fontWeight: FontWeight.bold,
  //       fontSize: 16,
  //     ),
  //   );
  // }

  // Widget sectionBody(String text) {
  //   return Padding(
  //     padding: const EdgeInsets.only(top: 8),
  //     child: Text(
  //       text,
  //       style: TextStyle(
  //         fontSize: 14,
  //         height: 1.6,
  //       ),
  //     ),
  //   );
  // }
}
