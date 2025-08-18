import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/home/controller/filter_controller.dart';
import 'package:my_travel_kaki_app/features/home/view/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class ShowSearchTour extends StatelessWidget {
  const ShowSearchTour({super.key});

  @override
  Widget build(BuildContext context) {
    final filterController = Get.put(FilterTripController());

    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: mq.width * .05),
        shadowColor: AppColors.black,
        elevation: .2,
        centerTitle: true,
        title: AppTextInter(
          text: 'Search',
          fontSize: AppSizer.fontSize20,
          color: AppColors.shelterBlack,
          fontWeight: FontWeight.w600,
        ),
        actions: [SvgPicture.asset(AppSvgs.filterIcon)],
      ),
      body: Padding(
        padding: EdgeInsets.all(mq.width * .05),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: filterController.filteredTours.length,
          itemBuilder: (context, index) {
            final tour = filterController.filteredTours[index];
            return TravelExperienceCard(
              imagePath: tour.images ?? "",
              category: tour.travelCategory ?? "",
              rating: tour.averageRating ?? 0,
              reviews: tour.numberOfUsersRated ?? 0,
              title: tour.title ?? "",
              location: tour.city ?? "",
              duration: "",
              price: tour.price?.toDouble() ?? 0,
              id: tour.sId,
            );
          },
        ),
      ),
    );
  }
}
