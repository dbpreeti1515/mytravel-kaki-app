import 'package:flutter/material.dart';

import '../../../../utils/components/appbar/app_appbar.dart';
import '../widgets/notification_item.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override

  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(width, height * 0.07),
            child: AppAppBar(
              title: 'Notifications',
            )),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            NotificationItem(
              heading:
              'New destinations await! Start your journey now.',
              time: '9:41',
            ),
            NotificationItem(
              heading:
              "Ready for a new adventure? Let's go.",
              time: '10:15',
            ),
          ],
        ),
      ),
    );
  }
}
