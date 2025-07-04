import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/app_svgs.dart';

class NavigationMenuController extends GetxController {
  static NavigationMenuController get instance => Get.find();

  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});

  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  List<BottomBarItemModel> bottomBarItems = [
    BottomBarItemModel(
      title: "Home",
      selectedIcon: AppSvgs.homeUnselected,
      unselectedIcon: AppSvgs.homeUnselected,
    ),
    BottomBarItemModel(
      title: "Liked By",
      selectedIcon: AppSvgs.calendarSelected,
      unselectedIcon: AppSvgs.calendarUnselected,
    ),
    BottomBarItemModel(
      title: "Horoscope",
      selectedIcon: AppSvgs.calendarSelected,
      unselectedIcon: AppSvgs.calendarUnselected,
    ),
    BottomBarItemModel(
      title: "Chats",
      selectedIcon: AppSvgs.calendarSelected,
      unselectedIcon: AppSvgs.calendarUnselected,
    ),
    BottomBarItemModel(
      title: "Profile",
      selectedIcon: AppSvgs.profileSelected,
      unselectedIcon: AppSvgs.profileUnselected,
    ),
  ];

  @override
  void onInit() async {
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    super.onInit();
  }

  List<Widget> pages = [
    // HomeScreen(),
    // LikedByScreen(),
    // HoroscopeScreen(),
    // ChatScreen(),
    // ProfileScreen(),
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}

class BottomBarItemModel {
  final String title;
  final String selectedIcon;
  final String unselectedIcon;

  BottomBarItemModel({
    required this.title,
    required this.selectedIcon,
    required this.unselectedIcon,
  });
}


