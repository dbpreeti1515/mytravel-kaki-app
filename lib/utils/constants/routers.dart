// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:my_travel_kaki_app/features/booking_history/view/screen/booking_details_screen.dart';
// import 'package:my_travel_kaki_app/features/home/view/screen/filter_trip_screen.dart';

// import 'package:my_travel_kaki_app/features/profile/view/screen/term_condition_screen.dart';
// import 'package:my_travel_kaki_app/features/profile/view/screen/privacy_policy_screen.dart';
// import 'package:my_travel_kaki_app/features/static/splash/view/splash_screen.dart';
// import '../../features/auth/view/screen/basic_info_screen.dart';
// import '../../features/auth/view/screen/custom_travel_detail_screen.dart';
// import '../../features/auth/view/screen/email_verification_screen.dart';
// import '../../features/auth/view/screen/preference_screen.dart';
// import '../../features/auth/view/screen/sign_in_otp_screen.dart';
// import '../../features/auth/view/screen/signin_screen.dart';
// import '../../features/auth/view/screen/signup_screen.dart';
// import '../../features/home/view/screen/search_screen.dart';
// import '../../features/profile/view/screen/edit_preference_screen.dart';
// import '../../features/profile/view/screen/edit_profile_screen.dart';
// import '../../features/profile/view/screen/help_support_screen.dart';

// import 'package:my_travel_kaki_app/features/notification/view/screens/notification_screen.dart';

// import '../../features/navigation/view/screen/bottom_nav_bar.dart';
// import '../../features/static/onboarding/view/screen/on_boarding_screen.dart';
// import '../../features/trip_details/view/screen/trip_contact_info.dart';
// import '../../features/trip_details/view/screen/trip_details_screen.dart';

// class AppGoRouter {
//   static GoRouter router = GoRouter(
//     routes: [
//       _createRoute("/", SplashScreen()),
//       _createRoute(AppRouter.onBoarding, OnboardingScreenView()),
//       _createRoute(AppRouter.basicInfoScreen, BasicInfoScreen()),
//       _createRoute(
//           AppRouter.customTravelDetailScreen, CustomTravelDetailScreen()),
//       GoRoute(
//         path: AppRouter.signInOtpScreen,
//         name: 'signInOtpScreen', // optional if using goNamed/pushNamedNamed
//         pageBuilder: (context, state) {
//           final email = state.extra as String? ?? '';
//           return _buildTransitionPage(
//             context,
//             state,
//             SignInOtpScreen(email: email),
//           );
//         },
//       ),
//       _createRoute(
//           AppRouter.emailVerificationScreen, EmailVerificationScreen()),
//       _createRoute(AppRouter.signInScreen, SigninScreen()),
//       _createRoute(AppRouter.signUpScreen, SignUpScreen()),
//       _createRoute(AppRouter.preferenceScreen, PreferenceScreen()),
//       _createRoute(AppRouter.tripDetailScreen, TripDetailsScreen()),
//       _createRoute(AppRouter.tripContactInfo, TripContactInfoScreen()),
//       _createRoute(AppRouter.searchScreen, SearchScreen()),
//       _createRoute(AppRouter.filterTripScreen, FilterTripScreen()),

//       // _createRoute(AppRouter.notification, const NotificationScreen()),
//       // _createRoute(AppRouter.appSetting, const AppSettings()),
//       // _createRoute(AppRouter.accountSetting, AccountSettingsScreen()),
//       // _createRoute(AppRouter.privacyPolicy, const PrivacyPolicyScreen()),
//       // _createRoute(AppRouter.termsNConditon, const TermsAndConditionsScreen()),
//       // _createRoute(AppRouter.changePassword, const ChangePasswordScreen()),

//       // GoRoute(
//       //   path: AppRouter.verifyEmail,
//       //   pageBuilder: (context, state) {
//       //     final email = state.uri.queryParameters['email'];
//       //     return _buildTransitionPage(
//       //       context,
//       //       state,
//       //       VerifyEmailScreen(email: email),
//       //     );
//       //   },
//       // ),
//       // GoRoute(
//       //   path: AppRouter.newResetPassword,
//       //   pageBuilder: (context, state) {
//       //     final email = state.uri.queryParameters['email'];
//       //     return _buildTransitionPage(
//       //       context,
//       //       state,
//       //       NewResetPasswordScreen(email: email!),
//       //     );
//       //   },
//       // ),

//       // -- Tushar

// //       _createRoute("/", const DashboardView()),
//       _createRoute(AppRouter.bookingDetails, BookingDetailsScreen()),
//       // _createRoute(AppRouter.dashboardView, const DashboardView()),

//       _createRoute(AppRouter.bottomNavBar, const BottomNavBar()),
//       // _createRoute(AppRouter.navigationMenu, const DashboardView()),
//       _createRoute(AppRouter.notification, const NotificationScreen()),

// //       _createRoute("/", const DashboardView()),
//       //-- Preeti
//       _createRoute(AppRouter.editProfile, EditProfileScreen()),
//       _createRoute(AppRouter.editPreference, EditPreferenceScreen()),
//       _createRoute(AppRouter.helpSupport, HelpSupportScreen()),
//       _createRoute(AppRouter.termsNConditon, TermsAndConditionsScreen()),
//       _createRoute(AppRouter.privacyPolicy, PrivacyPolicyScreen()),

//       // -- Rohit
//       // _createRoute("/",  OnboardingScreenView()),
//     ],
//   );

//   static GoRoute _createRoute(String path, Widget child) {
//     return GoRoute(
//       path: path,
//       pageBuilder: (context, state) =>
//           _buildTransitionPage(context, state, child),
//     );
//   }

//   static Page _buildTransitionPage(
//       BuildContext context, GoRouterState state, Widget child) {
//     return CustomTransitionPage(
//       key: state.pageKey,
//       child: child,
//       transitionsBuilder: (context, animation, secondaryAnimation, child) {
//         return FadeTransition(
//           opacity: animation,
//           child: child,
//         );
//       },
//     );
//   }
// }

// abstract class AppRouter {
//   AppRouter._();

//   // -- Auth
//   static const splash = '/';
//   static const onBoarding = '/on-boarding';
//   static const auth = '/auth';

//   static const basicInfoScreen = '/basic_info_screen';
//   static const customTravelDetailScreen = '/custom_travel_detail_screen';
//   static const signInOtpScreen = '/sign_in_otp_screen';
//   static const emailVerificationScreen = '/email_verification_screen';
//   static const signInScreen = '/signin_screen';
//   static const signUpScreen = '/signup_screen';
//   static const preferenceScreen = '/preference_screen';

//   static const bottomNavBar = '/bottom_nav_bar';

//   // -- bottom navigation
//   static const navigationMenu = '/navigation-menu';

//   static const home = '/home';
//   static const searchScreen = '/search_screen';
//   static const filterTripScreen = '/filter_trip_screen';
//   static const discover = '/discover';
//   static const bookingHistory = '/bookingHistory';
//   static const tripDetailScreen = '/trip_details_screen';
//   static const tripContactInfo = '/trip_contact_info';
//   static const profile = '/profile';
//   static const editProfile = '/edit_profile_screen';
//   static const editPreference = '/edit_preference';

//   static const notification = '/notification';

//   static const appSetting = '/app-setting';
//   static const accountSetting = '/account-setting';
//   static const privacyPolicy = '/privacy_policy_screen';
//   static const helpSupport = '/help_support_screen';
//   static const termsNConditon = '/term_condition_screen';
//   static const changePassword = '/change-password';
//   static const aboutUs = '/about-us';
//   static const faq = '/faq';
//   //--ashu
//   static const bookingDetails = '/booking_details_screen';
// }
