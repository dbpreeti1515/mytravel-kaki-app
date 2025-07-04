import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controller/bottom_nav_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(NavigationMenuController());

    return SafeArea(
      child: Scaffold(
        // body: child,
        body :PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          children: controller.pages,
        ),
        bottomNavigationBar: PhysicalModel(
          color: Colors.white,
          elevation: 8,
          shadowColor: Colors.black.withOpacity(0.15),
          child: BottomAppBar(
            padding: EdgeInsets.only(top: 6),
            height: height * 0.09,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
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
}

class BottomNavBarItem extends StatelessWidget {
  final int index;

  const BottomNavBarItem({
    required this.index,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = NavigationMenuController.instance;
    return Obx(
          () {
        final isSelected = controller.selectedIndex.value == index;
        return Row(
          children: [
            GestureDetector(
              onTap: () => controller.onItemTapped(index),
              child: SvgPicture.asset(
                isSelected
                    ? controller.bottomBarItems[index].selectedIcon
                    : controller.bottomBarItems[index].unselectedIcon,
              ),
            ),
          ],
        );
      },
    );
  }
}
