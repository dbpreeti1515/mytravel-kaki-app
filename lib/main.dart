import 'package:flutter/material.dart';
import 'package:my_travel_kaki_app/data/datasources/local/storage_utility.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import 'package:my_travel_kaki_app/utils/constants/routers.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:flutter/services.dart';

void main() async {
  await AppLocalStorage.init('myBucket');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return GlobalLoaderOverlay(
        duration: Durations.medium4,
        reverseDuration: Durations.medium4,
        overlayColor: Colors.grey.withOpacity(0.6),
        overlayWidgetBuilder: (_) {
          //ignored progress for the moment
          return Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        },
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false, // Disable the debug banner
          routeInformationParser: AppGoRouter.router.routeInformationParser,
          routerDelegate: AppGoRouter.router.routerDelegate,
          routeInformationProvider: AppGoRouter.router.routeInformationProvider,
          title: 'MyTravelKaki', // Set the app title
          theme: ThemeData(
              scaffoldBackgroundColor: AppColors.appScaffold,
              colorScheme: const ColorScheme.light(
                primary: AppColors.primary,
                onPrimary: Colors.white,
              )), // Apply the app theme
          // key: navigatorKey,
        ));
  }
}
