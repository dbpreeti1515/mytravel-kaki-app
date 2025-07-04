import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/screen/booking_history.dart';
import 'package:my_travel_kaki_app/features/discover/view/screen/discover_screen.dart';
import '../../../utils/constants/app_svgs.dart';
import '../../home/view/screen/home_screen.dart';
import '../../profile/view/screen/profile_screen.dart';

class NavigationMenuController extends GetxController {
  static NavigationMenuController get instance => Get.find();

  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});

  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  List<BottomBarItemModel> bottomBarItems = [
    BottomBarItemModel(
      title: "Home",
      selectedIcon: AppSvgs.homeSelected,
      unselectedIcon: AppSvgs.homeUnselected,
    ),
    BottomBarItemModel(
      title: "Discover",
      selectedIcon: AppSvgs.discoverSelected,
      unselectedIcon: AppSvgs.discoverUnselected,
    ),
    BottomBarItemModel(
      title: "Booking History",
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
    HomeScreen(),
    DiscoverScreen(),
    BookingHistoryScreen(),
    ProfileScreen(),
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


