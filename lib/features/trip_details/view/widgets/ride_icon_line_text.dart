import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
