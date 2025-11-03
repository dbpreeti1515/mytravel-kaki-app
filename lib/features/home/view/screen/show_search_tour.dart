import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/home/controller/filter_controller.dart';
import 'package:my_travel_kaki_app/features/home/view/widgets/travel_experience_card.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';

class ShowSearchTour extends StatelessWidget {
  const ShowSearchTour({super.key});

  @override
  Widget build(BuildContext context) {
    final filterController = Get.put(FilterTripController());

    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        shadowColor: AppColors.black,
        elevation: .2,
        centerTitle: true,
        title: AppTextInter(
          text: 'Search',
          fontSize: AppSizer.fontSize20,
          color: AppColors.shelterBlack,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(mq.width * .05),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: mq.width * 0.04,
            mainAxisSpacing: mq.width * 0.02,
            childAspectRatio: 0.58,
          ),
          shrinkWrap: true,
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
              price: tour.discountedPrice!.toDouble() == 0.0
                  ? tour.price!.toDouble()
                  : tour.discountedPrice!.toDouble(),
              id: tour.sId,
            );
          },
        ),
      ),
    );
  }
}
