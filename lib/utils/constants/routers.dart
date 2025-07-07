import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_travel_kaki_app/features/booking_history/view/screen/booking_details_screen.dart';
import 'package:my_travel_kaki_app/features/discover/view/screen/discover_screen.dart';

import 'package:my_travel_kaki_app/features/profile/view/screen/term_condition_screen.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/privacy_policy_screen.dart';
import '../../features/navigation/view/screen/dashboard_view.dart';
import '../../features/profile/view/screen/edit_profile_screen.dart';
import '../../features/profile/view/screen/help_support_screen.dart';

import 'package:my_travel_kaki_app/features/notification/view/screens/notification_screen.dart';

import '../../features/navigation/view/screen/bottom_nav_bar.dart';


class AppGoRouter {
  static GoRouter router = GoRouter(
    routes: [
      // _createRoute("/", const SplashScreen()),
      // _createRoute(AppRouter.onBoarding, const OnboardingScreen()),
      // _createRoute(AppRouter.signIn, const SignInScreen()),
      // _createRoute(AppRouter.signUp, const SignUpScreen()),
      // _createRoute(AppRouter.forgetPassword, const ForgetPasswordScreen()),
      // _createRoute(AppRouter.emailVerified, const EmailVerifiedScreen()),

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

      _createRoute("/", const BottomNavBar()),
      // _createRoute(AppRouter.navigationMenu, const DashboardView()),
      _createRoute(AppRouter.notification, const NotificationScreen()),
      
//       _createRoute("/", const DashboardView()),
      //-- Preeti
      _createRoute(AppRouter.editProfile,  EditProfileScreen()),
      _createRoute(AppRouter.helpSupport,  HelpSupportScreen()),
      _createRoute(AppRouter.termsNConditon,  TermsAndConditionsScreen()),
      _createRoute(AppRouter.privacyPolicy,  PrivacyPolicyScreen()),
 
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
  static const signUp = '/signup';
  static const signIn = '/signin';
  static const forgetPassword = '/forget-password';
  static const verifyOtp = '/verify-otp';
  static const verifyEmail = '/verify-email';
  static const emailVerified = "/email-verified";
  static const resetPassword = '/reset-password';
  static const newResetPassword = '/new-reset-password';
  static const navigation = '/navigation';

  // -- bottom navigation
  static const navigationMenu = '/navigation-menu';

  static const home = '/home';
  static const discover = '/discover';
  static const bookingHistory = '/bookingHistory';
  static const profile = '/profile';
  static const editProfile = '/edit_profile_screen';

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
