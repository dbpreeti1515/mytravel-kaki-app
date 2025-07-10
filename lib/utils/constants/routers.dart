import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/screen/booking_details_screen.dart';
import 'package:my_travel_kaki_app/features/discover/view/screen/discover_screen.dart';
import 'package:my_travel_kaki_app/features/home/view/screen/filter_trip_screen.dart';

import 'package:my_travel_kaki_app/features/profile/view/screen/term_condition_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/privacy_policy_screen.dart';
import 'package:my_travel_kaki_app/features/static/splash/view/splash_screen.dart';
import '../../features/auth/view/screen/basic_info_screen.dart';
import '../../features/auth/view/screen/custom_travel_detail_screen.dart';
import '../../features/auth/view/screen/email_verification_screen.dart';
import '../../features/auth/view/screen/preference_screen.dart';
import '../../features/auth/view/screen/sign_in_otp_screen.dart';
import '../../features/auth/view/screen/signin_screen.dart';
import '../../features/auth/view/screen/signup_screen.dart';
import '../../features/home/view/screen/search_screen.dart';
import '../../features/profile/view/screen/edit_preference_screen.dart';
import '../../features/profile/view/screen/edit_profile_screen.dart';
import '../../features/profile/view/screen/help_support_screen.dart';

import 'package:my_travel_kaki_app/features/notification/view/screens/notification_screen.dart';

import '../../features/navigation/view/screen/bottom_nav_bar.dart';
import '../../features/static/onboarding/view/screen/on_boarding_screen.dart';
import '../../features/trip_details/view/screen/trip_contact_info.dart';
import '../../features/trip_details/view/screen/trip_details_screen.dart';


class AppGoRouter {
  static GoRouter router = GoRouter(
    routes: [
      _createRoute("/",  SplashScreen()),
      // _createRoute("/",  TripDetailsScreen()),
      // _createRoute("/",  FilterTripScreen()),
      // _createRoute("/",  SearchScreen()),
      _createRoute(AppRouter.onBoarding,  OnboardingScreenView()),
      _createRoute(AppRouter.basic_info_screen,  BasicInfoScreen()),
      _createRoute(AppRouter.custom_travel_detail_screen,  CustomTravelDetailScreen()),
      _createRoute(AppRouter.sign_in_otp_screen,  SignInOtpScreen()),
      _createRoute(AppRouter.email_verification_screen,  EmailVerificationScreen()),
      _createRoute(AppRouter.signin_screen,  SigninScreen()),
      _createRoute(AppRouter.signup_screen,  SignUpScreen()),
      _createRoute(AppRouter.preference_screen,  PreferenceScreen()),
      _createRoute(AppRouter.trip_details_screen,  TripDetailsScreen()),
      _createRoute(AppRouter.trip_contact_info,  TripContactInfoScreen()),
      _createRoute(AppRouter.search_screen,  SearchScreen()),
      _createRoute(AppRouter.filter_trip_screen,  FilterTripScreen()),

      // _createRoute(AppRouter.notification, const NotificationScreen()),
      // _createRoute(AppRouter.appSetting, const AppSettings()),
      // _createRoute(AppRouter.accountSetting, AccountSettingsScreen()),
      // _createRoute(AppRouter.privacyPolicy, const PrivacyPolicyScreen()),
      // _createRoute(AppRouter.termsNConditon, const TermsAndConditionsScreen()),
      // _createRoute(AppRouter.changePassword, const ChangePasswordScreen()),

      // GoRoute(
      //   path: AppRouter.verifyEmail,
      //   pageBuilder: (context, state) {
      //     final email = state.uri.queryParameters['email'];
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       VerifyEmailScreen(email: email),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRouter.newResetPassword,
      //   pageBuilder: (context, state) {
      //     final email = state.uri.queryParameters['email'];
      //     return _buildTransitionPage(
      //       context,
      //       state,
      //       NewResetPasswordScreen(email: email!),
      //     );
      //   },
      // ),

      // -- Tushar

//       _createRoute("/", const DashboardView()),
      _createRoute(AppRouter.bookingDetails, BookingDetailsScreen()),
      // _createRoute(AppRouter.dashboardView, const DashboardView()),

      _createRoute(AppRouter.bottomNavBar, const BottomNavBar()),
      // _createRoute(AppRouter.navigationMenu, const DashboardView()),
      _createRoute(AppRouter.notification, const NotificationScreen()),
      
//       _createRoute("/", const DashboardView()),
      //-- Preeti
      _createRoute(AppRouter.editProfile,  EditProfileScreen()),
      _createRoute(AppRouter.editPreference,  EditPreferenceScreen()),
      _createRoute(AppRouter.helpSupport,  HelpSupportScreen()),
      _createRoute(AppRouter.termsNConditon,  TermsAndConditionsScreen()),
      _createRoute(AppRouter.privacyPolicy,  PrivacyPolicyScreen()),

      // -- Rohit
      // _createRoute("/",  OnboardingScreenView()),


    ],
  );

  static GoRoute _createRoute(String path, Widget child) {
    return GoRoute(
      path: path,
      pageBuilder: (context, state) =>
          _buildTransitionPage(context, state, child),
    );
  }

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
}

abstract class AppRouter {
  AppRouter._();

  // -- Auth
  static const splash = '/';
  static const onBoarding = '/on-boarding';
  static const auth = '/auth';

  static const basic_info_screen = '/basic_info_screen';
  static const custom_travel_detail_screen = '/custom_travel_detail_screen';
  static const sign_in_otp_screen = '/sign_in_otp_screen';
  static const email_verification_screen = '/email_verification_screen';
  static const signin_screen = '/signin_screen';
  static const signup_screen = '/signup_screen';
  static const preference_screen = '/preference_screen';

  static const bottomNavBar = '/bottom_nav_bar';

  // -- bottom navigation
  static const navigationMenu = '/navigation-menu';

  static const home = '/home';
  static const search_screen = '/search_screen';
  static const filter_trip_screen = '/filter_trip_screen';
  static const discover = '/discover';
  static const bookingHistory = '/bookingHistory';
  static const trip_details_screen = '/trip_details_screen';
  static const trip_contact_info = '/trip_contact_info';
  static const profile = '/profile';
  static const editProfile = '/edit_profile_screen';
  static const editPreference = '/edit_preference';

  static const notification = '/notification';


  static const appSetting = '/app-setting';
  static const accountSetting = '/account-setting';
  static const privacyPolicy = '/privacy_policy_screen';
  static const helpSupport = '/help_support_screen';
  static const termsNConditon = '/term_condition_screen';
  static const changePassword = '/change-password';
  static const aboutUs = '/about-us';
  static const faq = '/faq';
  //--ashu
  static const bookingDetails = '/booking_details_screen';
}
