import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controller/bottom_nav_controller.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final controller = Get.put(NavigationMenuController());

    return SafeArea(
      child: Scaffold(
        body: PageView(
          physics: const NeverScrollableScrollPhysics(),
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          children: controller.pages,
        ),

        bottomNavigationBar: Container(
          height: height * 0.09,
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
