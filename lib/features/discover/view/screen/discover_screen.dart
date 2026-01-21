import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class DiscoverScreen extends StatelessWidget {
  DiscoverScreen({
    super.key,
  });

  final HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: AppTextPoppins(
            text: 'Discover',
            fontSize: AppSizer.fontSize18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: AppTextPoppins(
                  text: 'New Experiences',
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: height * 0.04),

              /// Vertical Cards
              Obx(() => controller.isDiscoverTourLoading.value
                  ? buildDiscoverTourShimmer(width, controller)
                  : controller.discoverTour.isNotEmpty
                      ? buildDiscoverTourList(width, controller)
                      : buildEmptyTour(height, width)),
            ],
          ),
        ));
  }
}
