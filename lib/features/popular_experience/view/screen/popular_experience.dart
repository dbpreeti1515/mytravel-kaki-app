import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:my_travel_kaki_app/features/home/controller/home_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:my_travel_kaki_app/utils/components/appbar/app_appbar.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../home/widgets/travel_experience_card.dart';
import '../../../navigation/controller/bottom_nav_controller.dart';
import '../../../trip_details/view/widgets/tour_widgets.dart';

class PopularExperience extends StatelessWidget {
  PopularExperience({
    super.key,
  });

  HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(width, height * 0.07),
            child: AppAppBar(
              title: 'Popular Experience',
              isBackIcon: false,
            )),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: AppTextPoppins(text: 'New Experience', fontSize: AppSizer.fontSize16, fontWeight: FontWeight.w600,),
              ),
              SizedBox(height: height * 0.04),
              // TravelExperienceCard(
              //   imagePath: AppImages.dummyRafting,
              //   category: 'Water Activity',
              //   rating: 4.5,
              //   reviews: 780,
              //   title: 'Guided Kayaking Tour',
              //   location: 'New Zealand',
              //   duration: '6 Hours',
              //   pickup: 'Pickup Available',
              //   price: 30,
              //   width: double.infinity,
              //   height: 250,
              // ),

              /// Vertical Cards
              Obx(() => controller.isPopularTourLoading.value
                  ? buildPopularTourShimmer(width ,height , controller, isHorizontalScroll: false)
                  : buildPopularTourList(width , height ,controller, isHorizontalScroll: false)),
            ],
          ),
        )
    );
  }
}
