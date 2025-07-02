import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../text/app_text.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_svgs.dart';
import '../../constants/routers.dart';

class SwitchProfileAppBar extends StatelessWidget {
  const SwitchProfileAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      color: AppColors.lightYellow,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: CircleAvatar(
              radius: width * 0.05,
              backgroundColor: AppColors.black,
              child: SvgPicture.asset(
                AppSvgs.menuHome,
                width: width * 0.055,
              ),
            ),
          ),
          InkWell(
            onTap: () => context.go(AppRouter.home),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.01,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(width * 0.05),
                    color: AppColors.black,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppSvgs.swap,
                        width: width * 0.05,
                      ),
                      SizedBox(width: width * 0.02),
                      AppTextLato(
                        text: "Swtich Profile",
                        color: AppColors.white,
                        fontSize: AppSizer.fontSize14,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: width * 0.03),
                InkWell(
                  onTap: () => context.push(AppRouter.notification),
                  child: CircleAvatar(
                    radius: width * 0.05,
                    backgroundColor: AppColors.black,
                    child: SvgPicture.asset(
                      AppSvgs.bell,
                      width: width * 0.055,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
