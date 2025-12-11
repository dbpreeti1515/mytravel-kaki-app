import 'package:flutter/material.dart';
import '../text/app_text.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';

class AppAppBar extends StatelessWidget {
  final String title;
  final bool? isBackIcon;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  const AppAppBar(
      {super.key,
      required this.title,
      this.isBackIcon,
      this.onBack,
      this.actions});

  @override
  Widget build(BuildContext context) {
    // final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return AppBar(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      shadowColor: AppColors.grey.withAlpha((0.2 * 255).round()),
      elevation: 4.0,
      leading: isBackIcon == false
          ? null
          : InkWell(
              onTap: onBack ?? () => Navigator.pop(context),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.black,
                size: width * 0.04,
              ),
            ),
      title: AppTextPoppins(
        text: title,
        fontSize: AppSizer.fontSize18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      centerTitle: true,
      actions: actions,
    );
  }
}
