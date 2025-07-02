import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../text/app_text.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';

class AppAppBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  const AppAppBar({super.key, required this.title, this.onBack});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return AppBar(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      shadowColor: AppColors.grey.withOpacity(0.5),
      elevation: 4.0,
      leading: InkWell(
        onTap: onBack ?? () => Navigator.pop(context),
        child: Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.black,
          size: width * 0.04,
        ),
      ),
      title: AppTextPoppins(
        text: title,
        fontSize: AppSizer.fontSize18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      centerTitle: true,
    );

    // SafeArea(
    //   bottom: false,
    //   child: Container(
    //     decoration: BoxDecoration(
    //       color: AppColors.white,
    //       boxShadow: [
    //         BoxShadow(
    //           color: AppColors.grey.withOpacity(0.5),
    //           offset: const Offset(0, 2),
    //           blurRadius: 2,
    //         ),
    //       ],
    //     ),
    //     padding: EdgeInsets.only(left: width * 0.02, bottom: height * 0.012),
    //     child: Row(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         InkWell(
    //           onTap: onBack ?? () => Navigator.pop(context),
    //           child: Padding(
    //             padding:
    //                 EdgeInsets.only(top: height * 0.01, left: width * 0.02),
    //             child: Icon(
    //               Icons.arrow_back_ios,
    //               size: width * 0.045,
    //             ),
    //           ),
    //         ),
    //         SizedBox(width: width * 0.28),
    //         AppTextLato(
    //           text: title,
    //           fontSize: AppSizer.fontSize20,
    //           fontWeight: FontWeight.bold,
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
