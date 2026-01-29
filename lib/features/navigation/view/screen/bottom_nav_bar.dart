// ignore_for_file: deprecated_member_use, must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../controller/bottom_nav_controller.dart';

class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});

  DateTime? lastBackPress;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationMenuController());
    final h = MediaQuery.sizeOf(context).height;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) _handleBackPress(context);
      },
      child: Scaffold(
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          children: controller.pages,
        ),
        bottomNavigationBar: SafeArea(
          child: BottomAppBar(
            height: h * 0.085,
            color: Colors.transparent,
            elevation: 1,
            shape: const CircularNotchedRectangle(),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                BottomNavBarItem(index: 0),
                BottomNavBarItem(index: 1),
                BottomNavBarItem(index: 2),
                BottomNavBarItem(index: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleBackPress(BuildContext context) {
    final now = DateTime.now();
    if (lastBackPress == null ||
        now.difference(lastBackPress!) > const Duration(seconds: 2)) {
      lastBackPress = now;
      _showExitToast(context);
    } else {
      SystemNavigator.pop(); // Exit app
    }
  }

  void _showExitToast(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Fluttertoast.showToast(
      msg: "Press again to exit",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }
}

class BottomNavBarItem extends StatelessWidget {
  final int index;

  const BottomNavBarItem({
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavigationMenuController>();
    return Obx(
      () {
        final isSelected = controller.selectedIndex.value == index;
        return Expanded(
          child: InkWell(
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            onTap: () => controller.onItemTapped(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  isSelected
                      ? controller.bottomBarItems[index].selectedIcon
                      : controller.bottomBarItems[index].unselectedIcon,
                ),
                SizedBox(
                  height: 5,
                ),
                AppTextInter(
                  text: controller.bottomBarItems[index].title,
                  color: isSelected ? AppColors.primary : AppColors.black,
                  fontSize: AppSizer.fontSize12,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
