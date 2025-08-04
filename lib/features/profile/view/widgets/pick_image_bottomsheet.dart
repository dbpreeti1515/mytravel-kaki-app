import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_svgs.dart';

void showImagePickerBottomSheet(BuildContext context,
    {required Function() cameraTap, required Function() galleryTap}) {
  var mq = MediaQuery.of(context).size;
  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(mq.width * .04)),
    ),
    builder: (_) {
      return Padding(
        padding: EdgeInsets.symmetric(
            vertical: mq.width * .025, horizontal: mq.width * .035),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: mq.width * .035),
            AppTextInter(
              text: 'Update Profile Picture',
              fontSize: AppSizer.fontSize18,
              color: AppColors.fontBlack,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: mq.width * .05),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOption(context,
                    imageUrl: AppSvgs.camera,
                    label: 'Camera',
                    onTap: cameraTap),
                _buildOption(context,
                    imageUrl: AppSvgs.gallery,
                    label: 'Gallery',
                    onTap: galleryTap),
              ],
            ),
            SizedBox(height: mq.width * .05),
          ],
        ),
      );
    },
  );
}

Widget _buildOption(BuildContext context,
    {required String imageUrl,
    required String label,
    required VoidCallback onTap}) {
  var mq = MediaQuery.of(context).size;
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          padding: EdgeInsets.all(mq.width * .04),
          decoration: BoxDecoration(
            color: AppColors.backContainer,
            borderRadius: BorderRadius.circular(mq.width * .035),
          ),
          child: SvgPicture.asset(
            imageUrl,
          ),
        ),
        SizedBox(height: mq.width * .025),
        AppTextInter(
          text: label,
          fontSize: AppSizer.fontSize16,
          color: AppColors.fontBlack,
          fontWeight: FontWeight.w500,
        )
      ],
    ),
  );
}
