// Itinerary Card with updated styling
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/widgets/ride_icon_line_text.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';

class ItineraryTabView extends StatelessWidget {
  ItineraryTabView({super.key});

  final TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => !tripController.isDetailFetched.value &&
              tripController.tourDetail.value.itinerary != null
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount:
                        tripController.tourDetail.value.itinerary!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (_, index) {
                      final item =
                          tripController.tourDetail.value.itinerary![index];
                      return ItineraryDayCard(
                        day: " Day ${item.day}",
                        title: "${item.title}",
                        itinerary: item,
                      );
                    },
                  ),
                ],
              ),
            )
          : const SizedBox(),
    );
  }
}

class ItineraryDayCard extends StatelessWidget {
  final String day;
  final String title;
  final Itinerary itinerary;

  ItineraryDayCard(
      {super.key,
      required this.day,
      required this.title,
      required this.itinerary});

  final TripController tripController = Get.put(TripController());
  @override
  Widget build(BuildContext context) {
    var isExpanded = false.obs;
    return Obx(() {
      return !isExpanded.value
          ? GestureDetector(
              onTap: () {
                isExpanded.value = !isExpanded.value;
              },
              child: Container(
                height: AppSizer.height * 0.08,
                padding: EdgeInsets.symmetric(
                  vertical: AppSizer.height * 0.02,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSizer.cardRadiusMd),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A838BB4),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizer.width * 0.02,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.containerLightGreyBorder,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(AppSizer.cardRadiusMd),
                            bottomRight:
                                Radius.circular(AppSizer.cardRadiusMd)),
                      ),
                      child: AppTextPoppins(
                          text: day,
                          fontSize: AppSizer.fontSize16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shadeBlack),
                    ),
                    SizedBox(width: AppSizer.width * 0.04),
                    AppTextPoppins(
                      text: title,
                      fontSize: AppSizer.fontSize14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textGrey1,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down, color: AppColors.textGrey1),
                    SizedBox(width: AppSizer.width * 0.04),
                  ],
                ),
              ),
            )
          : Container(
              padding: EdgeInsets.symmetric(
                vertical: AppSizer.height * 0.02,
              ),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSizer.cardRadiusMd),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A838BB4),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      isExpanded.value = !isExpanded.value;
                    },
                    child: Row(
                      children: [
                        Container(
                          height: AppSizer.height * 0.04,
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSizer.width * 0.02,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.containerLightGreyBorder,
                            borderRadius: BorderRadius.only(
                                bottomRight:
                                    Radius.circular(AppSizer.cardRadiusMd),
                                topRight:
                                    Radius.circular(AppSizer.cardRadiusMd)),
                          ),
                          child: AppTextPoppins(
                              text: day,
                              fontSize: AppSizer.fontSize16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.shadeBlack),
                        ),
                        SizedBox(width: AppSizer.width * 0.04),
                        AppTextPoppins(
                            text: title,
                            fontSize: AppSizer.fontSize14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textGrey1),
                        Spacer(),
                        const Icon(Icons.keyboard_arrow_up,
                            color: AppColors.textGrey1),
                        SizedBox(width: AppSizer.width * 0.04),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizer.width * 0.02,
                      vertical: AppSizer.height * 0.01,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info,
                          color: AppColors.greenColor,
                          size: AppSizer.width * 0.04,
                        ),
                        SizedBox(width: AppSizer.width * 0.02),
                        SizedBox(
                          width: AppSizer.width * 0.75,
                          child: AppTextPoppins(
                            text: itinerary.description ?? "",
                            fontSize: AppSizer.fontSize12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textGrey1,
                            maxLines: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSizer.height * 0.01),
                  ...(itinerary.activities ?? []).map(
                    (activity) => rideIconLineText(activity),
                  ),
                ],
              ),
            );
    });
  }
}
