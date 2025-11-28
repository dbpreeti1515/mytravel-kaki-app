import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/features/trip_details/model/tour_detail_model.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../../utils/helper/dotted_line.dart';
import '../../../../utils/utils.dart';

Widget rideIconLineText(Activity activity) {
  var dottedLineHeight = 0.0;
  var titleDottedLine = Utils.calculateDottedLineHeight(
      AppRes.appContext, activity.label ?? "Data Unavailable");
  final ticketDottedLine =
      Utils.calculateDottedLineHeight(AppRes.appContext, "text") + 24;
  final imageDottedLine =
      Utils.calculateDottedLineHeight(AppRes.appContext, "text") * 3.2 + 24;
  final noteDottedLine = Utils.calculateDottedLineHeight(
      AppRes.appContext, activity.note ?? "Data Unavailable");

  if (activity.label != null && activity.label!.isNotEmpty) {
    dottedLineHeight += titleDottedLine;
  }
  if (activity.images != null && activity.images!.isNotEmpty) {
    dottedLineHeight += imageDottedLine;
  }
  if (activity.ticketIncluded != null && activity.ticketIncluded == true) {
    dottedLineHeight += ticketDottedLine;
  }

  log("-------------heigth of AppRes.height * 0.03 = ${AppRes.height * 0.03}-----------//total $dottedLineHeight text $titleDottedLine  image $imageDottedLine = ${AppRes.height * 0.08}");

  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSizer.width * 0.02,
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              children: [
                Image.network(activity.icon ?? "",
                    height: AppSizer.width * 0.04,
                    errorBuilder: (context, error, stackTrace) {
                  return SvgPicture.asset(
                    AppSvgs.activitiesIcon,
                    height: AppSizer.width * 0.04,
                  );
                }),
                SizedBox(
                  height: AppSizer.height * 0.01,
                ),
                CustomPaint(
                  painter: DottedLinePainter(),
                  size: Size(0, dottedLineHeight),
                ),
                SizedBox(
                  height: AppSizer.height * 0.012,
                ),
              ],
            ),
            SizedBox(
              width: AppSizer.width * 0.04,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    child: AppTextPoppins(
                      text: activity.label ?? "Data Unavailable",
                      maxLines: 40,
                      fontSize: AppSizer.fontSize12,
                      color: AppColors.textGrey,
                    ),
                  ),
                  activity.images != null
                      ? SizedBox(height: AppRes.height * 0.02)
                      : SizedBox(),
                  activity.images != null && activity.images!.isNotEmpty
                      ? SizedBox(
                          width: AppRes.width * 0.732,
                          height: AppRes.height * 0.11,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: activity.images!.length,
                            separatorBuilder: (_, __) =>
                                SizedBox(width: AppRes.width * 0.01),
                            itemBuilder: (_, index) {
                              return ClipRRect(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15)),
                                child: CacheImage(
                                  image: activity.images![index],
                                  isNetworkImage: true,
                                  width: AppRes.width * 0.42,
                                  height: AppRes.height * 0.08,
                                  fit: BoxFit.cover,
                                  errorWidget: SvgPicture.asset(
                                    AppSvgs.emptyImage,
                                    fit: BoxFit.scaleDown,
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      : SizedBox.shrink(),
                  SizedBox(height: AppRes.height * 0.02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppSvgs.icTicket,
                        height: AppRes.height * 0.021,
                        colorFilter: ColorFilter.mode(
                          activity.ticketIncluded ?? false
                              ? AppColors.green
                              : AppColors.redColor,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(
                        width: AppRes.width * 0.02,
                      ),
                      AppTextPoppins(
                        text: activity.ticketIncluded ?? false
                            ? "Ticket Included"
                            : "Ticket not included",
                        fontSize: AppSizer.fontSize12,
                        color: activity.ticketIncluded ?? false
                            ? AppColors.green
                            : AppColors.redColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: AppRes.height * 0.02),
        activity.note != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizer.width * 0.02,
                    ),
                    child: Column(
                      children: [
                        CustomPaint(
                          painter: DottedLinePainter(),
                          size: Size(0, noteDottedLine),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          AppSvgs.notesIcon,
                          height: AppSizer.width * 0.04,
                        ),
                        SizedBox(
                          width: AppSizer.width * 0.02,
                        ),
                        SizedBox(
                          width: AppSizer.width * 0.7,
                          child: AppTextPoppins(
                            text: activity.note ?? "Data Unavailable",
                            maxLines: 40,
                            fontSize: AppSizer.fontSize13,
                            color: AppColors.ornageColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : SizedBox.shrink(),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizer.width * 0.04,
            vertical: AppSizer.height * 0.02,
          ),
          child: Divider(
            color: AppColors.containerLightGreyBorder,
            height: 1,
            thickness: 1,
          ),
        )
      ],
    ),
  );
}

Widget rideIconLineTextImage(
    String text, String iconPath, List<String> imagePath) {
  final dottedLineHeight =
      Utils.calculateDottedLineHeight(AppRes.appContext, text);
  final extraDottedLine =
      Utils.calculateDottedLineHeight(AppRes.appContext, "text") * 7;

  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Column(
        children: [
          SvgPicture.asset(
            iconPath,
            height: AppSizer.width * 0.04,
          ),
          SizedBox(
            height: AppSizer.height * 0.01,
          ),
          CustomPaint(
            painter: DottedLinePainter(),
            size: Size(0, dottedLineHeight + extraDottedLine),
          ),
          SizedBox(
            height: AppSizer.height * 0.02,
          ),
        ],
      ),
      SizedBox(
        width: AppSizer.width * 0.04,
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: AppSizer.width * 0.7,
            child: AppTextPoppins(
              text: text,
              maxLines: 40,
              fontSize: AppSizer.fontSize12,
              color: AppColors.textGrey,
            ),
          ),
          SizedBox(
            height: AppRes.height * 0.04,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Place 1 (with rounded top-left corner)
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                child: Image.asset(AppImages.dummyPlaceOne,
                    height: AppRes.height * 0.12),
              ),
              SizedBox(width: AppRes.width * 0.03),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                child: Image.asset(AppImages.dummyPlaceTwo,
                    height: AppRes.height * 0.12),
              ),
            ],
          ),
          SizedBox(height: AppRes.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppSvgs.icTicket,
                height: AppRes.height * 0.021,
              ),
              SizedBox(
                width: AppRes.width * 0.02,
              ),
              AppTextPoppins(
                text: "Ticket Included",
                fontSize: AppSizer.fontSize12,
                color: AppColors.green,
              ),
            ],
          ),
          SizedBox(height: AppRes.height * 0.03),
        ],
      ),
    ],
  );
}
