import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/home/view/screen/show_search_tour.dart';
import 'package:my_travel_kaki_app/features/popular_experience/view/screen/popular_experience.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/refund_policy_screen.dart';

import 'package:my_travel_kaki_app/features/static/splash/view/splash_screen.dart';
import 'package:my_travel_kaki_app/features/static/onboarding/view/screen/on_boarding_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/basic_info_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/custom_travel_detail_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/email_verification_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/sign_in_otp_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/signin_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/signup_screen.dart';
import 'package:my_travel_kaki_app/features/auth/view/screen/preference_screen.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/screen/check_out_screen.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/screen/payment_webview.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/screen/pdf_view_screen.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/screen/trip_details_screen.dart';
import 'package:my_travel_kaki_app/features/trip_details/view/screen/trip_contact_info.dart';
import 'package:my_travel_kaki_app/features/home/view/screen/search_screen.dart';
import 'package:my_travel_kaki_app/features/home/view/screen/filter_trip_screen.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/screen/booking_details_screen.dart';
import 'package:my_travel_kaki_app/features/navigation/view/screen/bottom_nav_bar.dart';
import 'package:my_travel_kaki_app/features/notification/view/screens/notification_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/edit_profile_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/edit_preference_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/help_support_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/term_condition_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/privacy_policy_screen.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';

class AppRouter {
  static Page _buildTransitionPage(
      BuildContext context, GoRouterState state, Widget child) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  static GoRouter router = GoRouter(routes: [
    GoRoute(
      name: RouteConstants.initialRoutes,
      path: AppRoutes.initialRoutes,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, SplashScreen()),
    ),
    GoRoute(
      name: RouteConstants.onBoarding,
      path: AppRoutes.onBoarding,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, OnboardingScreenView()),
    ),
    GoRoute(
      name: RouteConstants.basicInfoScreen,
      path: AppRoutes.basicInfoScreen,
      pageBuilder: (context, state) {
        final userName = state.extra as String? ?? '';
        return _buildTransitionPage(
            context, state, BasicInfoScreen(userName: userName));
      },
    ),
    GoRoute(
      name: RouteConstants.customTravelDetailScreen,
      path: AppRoutes.customTravelDetailScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, CustomTravelDetailScreen()),
    ),
    GoRoute(
      name: RouteConstants.signInOtpScreen,
      path: AppRoutes.signInOtpScreen,
      pageBuilder: (context, state) {
        final email = state.extra as String? ?? '';
        return _buildTransitionPage(
            context, state, SignInOtpScreen(email: email));
      },
    ),
    GoRoute(
        name: RouteConstants.emailVerificationScreen,
        path: AppRoutes.emailVerificationScreen,
        pageBuilder: (context, state) {
          final email = state.extra as String? ?? '';
          return _buildTransitionPage(
              context, state, EmailVerificationScreen(email: email));
        }),
    GoRoute(
      name: RouteConstants.signInScreen,
      path: AppRoutes.signInScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, SigninScreen()),
    ),
    GoRoute(
      name: RouteConstants.signUpScreen,
      path: AppRoutes.signUpScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, SignUpScreen()),
    ),
    GoRoute(
      name: RouteConstants.preferenceScreen,
      path: AppRoutes.preferenceScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, PreferenceScreen()),
    ),
    GoRoute(
        name: RouteConstants.tripDetailScreen,
        path: AppRoutes.tripDetailScreen,
        pageBuilder: (context, state) {
          String tripId = state.extra as String? ?? '';
          return _buildTransitionPage(
              context, state, TripDetailsScreen(tripId: tripId));
        }),
    GoRoute(
      name: RouteConstants.tripContactInfo,
      path: AppRoutes.tripContactInfo,
      pageBuilder: (context, state) {
        // GetBookingcartData bookingCart =
        //     state.extra as GetBookingcartData? ?? GetBookingcartData();
        return _buildTransitionPage(
            // context, state, TripContactInfoScreen(bookingCart: bookingCart));
            context,
            state,
            TripContactInfoScreen());
      },
    ),
    GoRoute(
      name: RouteConstants.searchScreen,
      path: AppRoutes.searchScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, SearchScreen()),
    ),
    GoRoute(
      name: RouteConstants.filterTripScreen,
      path: AppRoutes.filterTripScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, FilterTripScreen()),
    ),
    GoRoute(
      name: RouteConstants.bookingDetails,
      path: AppRoutes.bookingDetails,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, BookingDetailsScreen()),
    ),
    GoRoute(
      name: RouteConstants.bottomNavBar,
      path: AppRoutes.bottomNavBar,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, BottomNavBar()),
    ),
    GoRoute(
      name: RouteConstants.notification,
      path: AppRoutes.notification,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, const NotificationScreen()),
    ),
    GoRoute(
      name: RouteConstants.editProfile,
      path: AppRoutes.editProfile,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, EditProfileScreen()),
    ),
    GoRoute(
      name: RouteConstants.editPreference,
      path: AppRoutes.editPreference,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, EditPreferenceScreen()),
    ),
    GoRoute(
      name: RouteConstants.helpSupport,
      path: AppRoutes.helpSupport,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, HelpSupportScreen()),
    ),
    GoRoute(
      name: RouteConstants.termsNConditon,
      path: AppRoutes.termsNConditon,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, TermsAndConditionsScreen()),
    ),
    GoRoute(
      name: RouteConstants.privacyPolicy,
      path: AppRoutes.privacyPolicy,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, PrivacyPolicyScreen()),
    ),
    GoRoute(
      name: RouteConstants.refundPolicy,
      path: AppRoutes.refundPolicy,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, RefundPolicyScreen()),
    ),
    GoRoute(
      name: RouteConstants.showSearchTour,
      path: AppRoutes.showSearchTour,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, ShowSearchTour()),
    ),

    ///rohit
    GoRoute(
      name: RouteConstants.popularExperience,
      path: AppRoutes.popularExperience,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, PopularExperience()),
    ),
    GoRoute(
      name: RouteConstants.checkOutScreen,
      path: AppRoutes.checkOutScreen,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, CheckOutScreen()),
    ),
    GoRoute(
        name: RouteConstants.pdfViewScreen,
        path: AppRoutes.pdfViewScreen,
        pageBuilder: (context, state) {
          String tripId = state.extra as String? ?? '';
          return _buildTransitionPage(
              context, state, PdfViewScreen(tripId: tripId));
        }),
    GoRoute(
      name: RouteConstants.paymentWebView,
      path: AppRoutes.paymentWebView,
      pageBuilder: (context, state) {
        String checkoutUrl = state.extra as String? ?? '';
        return _buildTransitionPage(
            context,
            state,
            PaymentWebView(
              checkoutUrl: checkoutUrl,
            ));
      },
    ),
  ]);
}
