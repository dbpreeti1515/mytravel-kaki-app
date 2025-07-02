// import 'package:flutter/material.dart';
// import 'package:smart_ride/utils/constants/app_colors.dart';
// import 'package:smart_ride/utils/constants/app_sizes.dart';

// import '../text/app_text.dart';

// class MyAppBar extends StatelessWidget {
//   final String text;
//   final Color? textColor;
//   final VoidCallback? onBack;
//   final bool? isBackIcon;
//   const MyAppBar({
//     super.key,
//     required this.text,
//     this.textColor,
//     this.onBack,
//     this.isBackIcon,
//   });
//   @override
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;
//     return Column(
//       children: [
//         SizedBox(height: height * 0.015),
//         AppBar(
//           surfaceTintColor: Colors.transparent,
//           backgroundColor: Colors.transparent,
//           elevation: 0.0,
//           leading: InkWell(
//             onTap: onBack ?? () => Navigator.pop(context),
//             child: Icon(
//               Icons.arrow_back_ios_new,
//               color: AppColor.black,
//               size: width * 0.05,
//             ),
//           ),
//           title: AppTextLato(
//             text: text,
//             fontSize: AppSizer.fontSize18,
//             fontWeight: FontWeight.w600,
//             color: textColor ?? Colors.black,
//           ),
//           centerTitle: true,
//         ),
//       ],
//     );
//   }
// }

// class MyAppBarWithoutButton extends StatelessWidget {
//   final String text;
//   final Color? textColor;
//   const MyAppBarWithoutButton({
//     super.key,
//     required this.text,
//     this.textColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         AppBar(
//           surfaceTintColor: Colors.transparent,
//           backgroundColor: Colors.transparent,
//           elevation: 0.0,
//           leading: const SizedBox(),
//           title: AppTextLato(
//             text: text,
//             fontSize: AppSizer.fontSize18,
//             fontWeight: FontWeight.w600,
//             color: textColor ?? Colors.white,
//           ),
//           centerTitle: true,
//         ),
//       ],
//     );
//   }
// }
