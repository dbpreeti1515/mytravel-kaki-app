import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_travel_kaki_app/features/trip_details/controller/trip_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

class AboutTabView extends StatefulWidget {
  const AboutTabView({super.key});

  @override
  State<AboutTabView> createState() => _AboutTabViewState();
}

class _AboutTabViewState extends State<AboutTabView> {
  TripController tripController = Get.put(TripController());

  bool _isExpanded = false;

  // Text Styles defined from the details
  final TextStyle headTextStyle = GoogleFonts.inter(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: AppColors.shadeBlack,
      height: 24.0 / 16.0);
  final TextStyle subTextStyle = GoogleFonts.inter(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: AppColors.textGrey1,
      height: 20.0 / 14.0);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final longText =
        tripController.tourDetail.value.about ?? 'Description UnAvailable';
    final shortText =
        longText.length > 100 ? '${longText.substring(0, 70)}...' : longText;

    return Obx(() {
      final detail = tripController.tourDetail.value;

      return !tripController.isDetailFetched.value
          ? Padding(
              padding: EdgeInsets.all(AppSizer.width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(AppSizer.width * 0.035),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius:
                          BorderRadius.circular(AppSizer.cardRadiusMd),
                      border:
                          Border.all(color: const Color(0xFFD1D3DB), width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextInter(
                            text: 'Trip Highlights',
                            fontSize: AppSizer.fontSize16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.shadeBlack),
                        SizedBox(height: AppSizer.height * 0.002),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.fastOutSlowIn,
                          child: RichText(
                            text: TextSpan(
                              style: subTextStyle,
                              children: [
                                TextSpan(
                                  text: _isExpanded ? longText : shortText,
                                ),
                                longText.length > 100
                                    ? TextSpan(
                                        text: _isExpanded
                                            ? ' Read Less...'
                                            : ' Read More...',
                                        style: subTextStyle.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            setState(() {
                                              _isExpanded = !_isExpanded;
                                            });
                                          },
                                      )
                                    : const TextSpan(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppTextPoppins(
                          text: 'Language',
                          fontSize: AppSizer.fontSize18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shadeBlack,
                        ),
                        SizedBox(height: AppSizer.height * 0.008),
                        AppTextPoppins(
                          text: detail.languages?.join(', ') ?? '',
                          fontSize: AppSizer.fontSize14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFDA7F03),
                        ),
                        SizedBox(height: AppSizer.height * 0.02),
                        AppTextInter(
                          text: "Hosted By",
                          fontSize: AppSizer.fontSize15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shadeBlack,
                        ),
                        AppTextInter(
                          text: detail.hostedBy ?? 'My Travel Kaki',
                          fontSize: AppSizer.fontSize13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.shadeBlack,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSizer.height * 0.01),

                  // Inclusions & Exclusions
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppTextInter(
                        text: "What's Included In This Experience?",
                        fontSize: AppSizer.fontSize18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.shadeBlack,
                      ),
                      SizedBox(height: AppSizer.height * 0.01),

                      // Inclusions
                      AppTextInter(
                        text: "Inclusions",
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF198F51),
                      ),

                      SizedBox(height: AppSizer.height * 0.01),
                      ...(detail.inclusion ?? []).map(
                        (item) => Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: AppSizer.width * 0.01,
                              vertical: AppSizer.height * 0.004),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                AppSvgs.inclusionsIcon,
                                width: AppSizer.width * .05,
                                height: AppSizer.width * 0.05,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: AppSizer.width * 0.02),
                              SizedBox(
                                width: AppSizer.width * 0.81,
                                child: AppTextInter(
                                  text: item,
                                  fontSize: AppSizer.fontSize14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textGrey1,
                                  maxLines: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: AppSizer.height * 0.012),

                      // Exclusions
                      AppTextInter(
                        text: "Exclusions",
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE04435),
                      ),
                      SizedBox(height: width * .01),
                      ...(detail.exclusion ?? []).map(
                        (item) => Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: AppSizer.width * 0.01,
                              vertical: AppSizer.height * 0.004),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                AppSvgs.exclusionsIcon,
                                width: AppSizer.width * .05,
                                height: AppSizer.width * 0.05,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: AppSizer.width * 0.02),
                              Expanded(
                                child: AppTextInter(
                                  text: item,
                                  fontSize: AppSizer.fontSize14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.textGrey1,
                                  maxLines: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: AppSizer.height * 0.01),
                      AppTextPoppins(
                        text: "Available Dates",
                        color: AppColors.shelterBlack,
                        fontSize: AppSizer.fontSize16,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: AppSizer.height * 0.01),
                      // Available Slots
                      (detail.availableSlot ?? []).isNotEmpty
                          ? SizedBox(
                              height: AppSizer.height * 0.18,
                              child: ListView.separated(
                                padding: EdgeInsets.only(right: width * 0.03),
                                scrollDirection: Axis.horizontal,
                                itemCount: detail.availableSlot!.length,
                                shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                separatorBuilder: (_, __) =>
                                    SizedBox(width: width * 0.02),
                                itemBuilder: (_, index) {
                                  final availableSlot =
                                      detail.availableSlot![index];
                                  final date = availableSlot.date ?? 'N/A';
                                  final time =
                                      '${availableSlot.reportingTime ?? 'N/A'} - ${availableSlot.departureTime ?? 'N/A'}';
                                  final description =
                                      'Slot available: ${availableSlot.totalSlots ?? 'N/A'}';
                                  final originalPrice =
                                      availableSlot.price ?? 0;
                                  final discountedPrice =
                                      availableSlot.discountedPrice ?? 0.0;
                                  return GestureDetector(
                                    onTap: () {
                                      tripController.selectedSlotId.value =
                                          availableSlot.id ?? '';
                                    },
                                    child: Obx(
                                      () => Container(
                                        width: width * 0.65,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.01),
                                        padding: const EdgeInsets.all(16.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border: Border.all(
                                            color: availableSlot.id ==
                                                    tripController
                                                        .selectedSlotId.value
                                                ? AppColors.primary
                                                : AppColors
                                                    .containerLightGreyBorder,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            AppTextPoppins(
                                              text: date,
                                              fontSize: AppSizer.fontSize14,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.primary,
                                            ),
                                            const SizedBox(height: 2),
                                            AppTextPoppins(
                                              text: time,
                                              fontSize: AppSizer.fontSize12,
                                              color: Colors.black87,
                                            ),
                                            const SizedBox(height: 2),
                                            AppTextPoppins(
                                              text: description,
                                              fontSize: AppSizer.fontSize12,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black54,
                                            ),
                                            const SizedBox(height: 8),
                                            if (discountedPrice > 0 &&
                                                discountedPrice !=
                                                    originalPrice)
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  AppTextPoppins(
                                                    text: "From ",
                                                    fontSize:
                                                        AppSizer.fontSize12,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.textGrey,
                                                  ),
                                                  AppTextPoppins(
                                                    text:
                                                        "RM ${originalPrice.toStringAsFixed(2)}",
                                                    fontSize:
                                                        AppSizer.fontSize12,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.textGrey,
                                                    textDecoration:
                                                        TextDecoration
                                                            .lineThrough,
                                                  ),
                                                ],
                                              ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                AppTextPoppins(
                                                  text:
                                                      'RM ${discountedPrice == 0 ? originalPrice.toStringAsFixed(2) : discountedPrice.toStringAsFixed(2)}',
                                                  fontSize: AppSizer.fontSize12,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.primary,
                                                ),
                                                const SizedBox(width: 4),
                                                AppTextPoppins(
                                                  text: 'per person',
                                                  fontSize: AppSizer.fontSize12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.black54,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                          : SizedBox(
                              child: Center(
                                child: AppTextPoppins(
                                    text: "No Slots Available",
                                    fontSize: AppSizer.fontSize14,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textGrey1),
                              ),
                            ),
                    ],
                  ),
                ],
              ),
            )
          : const SizedBox();
    });
  }
}
