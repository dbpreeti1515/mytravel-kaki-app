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
    final height = MediaQuery.sizeOf(context).height;
    final controller = Get.put(NavigationMenuController());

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
          child: Container(
            padding: EdgeInsets.symmetric(vertical: height * 0.01),
            height: height * 0.085,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomAppBar(
              color: Colors.transparent,
              elevation: 1,
              shape: const CircularNotchedRectangle(),
              notchMargin: 4,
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
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  isSelected
                      ? controller.bottomBarItems[index].selectedIcon
                      : controller.bottomBarItems[index].unselectedIcon,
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
