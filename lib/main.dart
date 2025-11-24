import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:my_travel_kaki_app/data/datasources/local/storage_utility.dart';
import 'package:my_travel_kaki_app/utils/components/routes/app_routes.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:flutter/services.dart';

import 'features/notification/services/notification_services.dart';

// Notification
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  final notificationService = NotificationService();
  notificationService.showNotification(message.data);
  log("Background Message: ${message.data}");
  final context = navigatorKey.currentContext;
  if (context != null) {
    // context.push(AppRoutes.NOTIFICATION_SCREEN);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    log('🔥 Firebase init error: $e');
  }

  await AppLocalStorage.init('myBucket');

  // Initializing notifications
  final notificationService = NotificationService();
  await notificationService.initialize();
  notificationService.getToken();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // black icons
        statusBarBrightness: Brightness.light, // iOS support
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return GlobalLoaderOverlay(
        duration: Durations.medium4,
        reverseDuration: Durations.medium4,
        overlayColor: Colors.grey.withAlpha((0.6 * 255).round()),
        overlayWidgetBuilder: (_) {
          //ignored progress for the moment
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false, // Disable the debug banner

          //---------------------------------------------- Routing ----------------------------
          routeInformationParser: AppRouter.router.routeInformationParser,
          routerDelegate: AppRouter.router.routerDelegate,
          routeInformationProvider: AppRouter.router.routeInformationProvider,
          key: navigatorKey, // For deep linking

          //----------------------------------------------Set Up---------------------------
          title: 'MyTravelKaki',
          theme: ThemeData(
              scaffoldBackgroundColor: AppColors.appScaffold,
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
              )),
        ));
  }
}
