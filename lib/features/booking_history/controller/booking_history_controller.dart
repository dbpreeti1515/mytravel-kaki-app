import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';

class BookingHistoryController extends GetxController {
  final historyTabs = ['Booked', 'Completed', 'Canceled'];
  final selectedTab = 0.obs;

  final bookedList = <Map<String, String>>[].obs;
  final completedList = <Map<String, String>>[].obs;
  final canceledList = <Map<String, String>>[].obs;

  List<Map<String, String>> get currentList {
    switch (selectedTab.value) {
      case 1:
        return completedList;
      case 2:
        return canceledList;
      default:
        return bookedList;
    }
  }

  void changeTab(int index) {
    selectedTab.value = index;
  }

  @override
  void onInit() {
    super.onInit();

    bookedList.assignAll([
      {
        'imageUrl': AppImages.dummyPlaceFour,
        'category': 'City Breaks',
        'title': 'Double Dreams in Paris',
        'location': 'Paris',
        'duration': '5 Days and 4 Nights',
        'rating': '4.5',
        'reviews': '675',
        'date': 'Jan 16 - Jan 20, 2025',
        'guests': '2 Adults and 1 Child',
        'policy': 'Free cancellation before January 15',
        'total': '\$1,050',
      },
    ]);
    completedList.assignAll([
      {
        'imageUrl': AppImages.dummyPlaceOne,
        'category': 'Adventure Trips',
        'title': 'Trekking in the Alps',
        'location': 'Switzerland',
        'duration': '7 Days and 6 Nights',
        'rating': '4.7',
        'reviews': '523',
        'date': 'Feb 10 - Feb 17, 2025',
        'guests': '1 Adult',
        'policy': 'No cancellation available',
        'total': '\$2,500',
      },
    ]);
    canceledList.assignAll([
      {
        'imageUrl': AppImages.dummyPlaceOne,
        'category': 'Beach Holidays',
        'title': 'Sunny Beach Escape',
        'location': 'Hawaii',
        'duration': '4 Days and 3 Nights',
        'rating': '4.3',
        'reviews': '110',
        'date': 'Mar 1 - Mar 4, 2025',
        'guests': '2 Adults',
        'policy': 'Canceled on Jan 12, 2025',
        'total': '\$750',
        'canceledOn': 'Jan 12, 2025',
      },
    ]);
  }
}
