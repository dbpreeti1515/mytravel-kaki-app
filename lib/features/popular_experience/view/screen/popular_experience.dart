import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/utils/components/appbar/app_appbar.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class PopularExperience extends StatelessWidget {
  PopularExperience({
    super.key,
  });

  final HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(width, height * 0.07),
            child: AppAppBar(
              title: "Featured Experiences",
              isBackIcon: false,
            )),
        body: SingleChildScrollView(
          controller: controller.popularScrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: AppTextPoppins(
                  text: "Featured Experiences",
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: height * 0.04),

              /// Vertical Cards
              Obx(() => controller.isPopularTourLoading.value
                  ? buildPopularTourShimmer(width, height, controller,
                      isHorizontalScroll: false)
                  : controller.popularTours.isEmpty
                      ? buildEmptyTour(height, width)
                      : Column(
                          children: [
                            buildPopularTourList(width, height, controller,
                                isHorizontalScroll: false),
                            if (controller.isMorePopularTourLoading.value)
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Center(
                                  child: buildDiscoverTourShimmer(
                                    width,
                                    controller,
                                  ),
                                ),
                              ),
                          ],
                        )),
            ],
          ),
        ));
  }
}
