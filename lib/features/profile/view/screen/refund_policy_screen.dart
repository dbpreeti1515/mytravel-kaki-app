import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:my_travel_kaki_app/features/profile/controller/cms_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';
import '../../../../utils/components/appbar/app_appbar.dart';

class RefundPolicyScreen extends StatelessWidget {
  RefundPolicyScreen({super.key});
  final CmsController controller = Get.put(CmsController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(width, height * 0.065),
          child: AppAppBar(
            title: 'Refund Policy',
          )),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (controller.cmsRefundPolicyHtmlData.value.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset(
                  AppSvgs.noData,
                  width: width * 0.8,
                ),
                AppTextInter(
                    text: "Refund Policy Not Found",
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w400,
                    color: AppColors.shadeBlack),
                SizedBox(height: height * 0.01),
                GestureDetector(
                  onTap: () {
                    controller.refundPolicy();
                  },
                  child: AppTextInter(
                      text: "Retry",
                      fontSize: width * 0.040,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ornageColor),
                ),
              ],
            ),
          );
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
          child: Html(
            data: controller.cmsRefundPolicyHtmlData.value,
          ),
        );
      }),
    );
  }
}
