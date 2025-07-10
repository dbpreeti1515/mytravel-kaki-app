import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';

import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../../utils/helper/dotted_line.dart';
import '../../../../utils/utils.dart';

Widget RideIconLineText(String text, String icon_path, ) {
  final dottedLineHeight =
  Utils.calculateDottedLineHeight(AppRes.appContext, text);
  // final dottedOneLineHeight = Utils.calculateDottedLineHeight(AppRes.appContext, "startAddress");

  return  Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Column(
        children: [
          SvgPicture.asset(
            icon_path,
            height: AppSizer.width*0.04,
          ),
          SizedBox(
            height: AppSizer.height * 0.01,),
          CustomPaint(
            painter: DottedLinePainter(),
            size: Size(0, dottedLineHeight),
          ),
          SizedBox(
            height: AppSizer.height * 0.02,),
        ],
      ),
      SizedBox(
        width: AppSizer.width * 0.04,
      ),
      SizedBox(
        width: AppSizer.width * 0.7,
        child: AppTextPoppins(
          text:
          text,
          maxLines: 40,
          fontSize: AppSizer.fontSize12,
          color: AppColors.textGrey,
        ),
      ),
    ],
  );
}

Widget RideIconLineTextImage(String text, String icon_path,String image_path ) {
  final dottedLineHeight =
  Utils.calculateDottedLineHeight(AppRes.appContext, text);
  final extraDottedLine =
  Utils.calculateDottedLineHeight(AppRes.appContext, "text")*7;
  // final dottedOneLineHeight = Utils.calculateDottedLineHeight(AppRes.appContext, "startAddress");

  return  Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Column(
        children: [
          SvgPicture.asset(
            icon_path,
            height: AppSizer.width*0.04,
          ),
          SizedBox(
            height: AppSizer.height * 0.01,),
          CustomPaint(
            painter: DottedLinePainter(),
            size: Size(0, dottedLineHeight+extraDottedLine),
          ),
          SizedBox(
            height: AppSizer.height * 0.02,),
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
              text:
              text,
              maxLines: 40,
              fontSize: AppSizer.fontSize12,
              color: AppColors.textGrey,
            ),
          ),

          SizedBox(height: AppRes.height * 0.04,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Place 1 (with rounded top-left corner)
              ClipRRect(
                borderRadius:
                BorderRadius.all( Radius.circular(15)),
                child: Image.asset(AppImages.dummyPlaceOne,
                    height: AppRes.height * 0.12),
              ),
              SizedBox(width: AppRes.width * 0.03),
              ClipRRect(
                borderRadius:
                BorderRadius.all( Radius.circular(15)),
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
            SvgPicture.asset(AppSvgs.ic_ticket, height: AppRes.height * 0.021,),
            SizedBox(width: AppRes.width * 0.02,),
            AppTextPoppins(text: "Ticket Included" , fontSize: AppSizer.fontSize12, color: AppColors.green,),

          ],),
          SizedBox(height: AppRes.height * 0.03),
        ],
      ),

    ],
  );
}

