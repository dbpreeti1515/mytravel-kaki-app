import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/utils/components/buttons/app_button.dart';
import 'package:my_travel_kaki_app/utils/components/internet/internet_controller.dart';
import 'package:my_travel_kaki_app/utils/components/text/app_text.dart';
import 'package:my_travel_kaki_app/utils/constants/app_colors.dart';
import 'package:my_travel_kaki_app/utils/constants/app_strings.dart';

class InternetCheckWrapper extends StatefulWidget {
  final Widget child;
  final bool showOverlay;

  const InternetCheckWrapper({
    super.key,
    required this.child,
    this.showOverlay = true,
  });

  @override
  State<InternetCheckWrapper> createState() => _InternetCheckWrapperState();
}

class _InternetCheckWrapperState extends State<InternetCheckWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleRefresh(ConnectivityController connectivityController) async {
    // Show loading state
    _animationController.reverse();
    await Future.delayed(const Duration(milliseconds: 300));

    // Check connectivity
    await connectivityController.checkInternet();

    // Animate back in if still disconnected
    if (!connectivityController.isConnected.value) {
      _animationController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Initialize connectivity controller if not already registered
    if (!Get.isRegistered<ConnectivityController>()) {
      Get.put(ConnectivityController(), permanent: true);
    }

    final connectivityController = Get.find<ConnectivityController>();
    // Simplified sizing helper since AppSizer is static
    double w(double width) => width;
    double h(double height) => height;

    return Obx(() {
      // Animate in/out based on connectivity
      if (!connectivityController.isConnected.value && widget.showOverlay) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_animationController.status != AnimationStatus.forward &&
              _animationController.status != AnimationStatus.completed) {
            _animationController.forward();
          }
        });
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_animationController.status != AnimationStatus.reverse &&
              _animationController.status != AnimationStatus.dismissed) {
            _animationController.reverse();
          }
        });
      }

      return Stack(
        children: [
          widget.child,
          if (widget.showOverlay && !connectivityController.isConnected.value)
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  color: AppColors.white,
                  child: SafeArea(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(w(24)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Animated WiFi Off Icon
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 800),
                              curve: Curves.elasticOut,
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: Container(
                                    width: w(120),
                                    height: w(120),
                                    decoration: BoxDecoration(
                                      color: AppColors.golden.withValues(
                                        alpha: 0.1,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.wifi_off_rounded,
                                      size: w(60),
                                      color: AppColors.golden,
                                    ),
                                  ),
                                );
                              },
                            ),
                            SizedBox(height: h(32)),
                            // Title
                            AppTextPoppins(
                              text: AppStrings.noInternetTitle,
                              fontSize: w(24),
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: h(16)),
                            // Description
                            AppTextPoppins(
                              text: AppStrings.noInternetMessage,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              color: AppColors.grey,
                            ),
                            SizedBox(height: h(40)),

                            AppButton(
                              width: w(200),
                              onTap: () {
                                _handleRefresh(connectivityController);
                              },
                              text: "Retry",
                              buttonColor: AppColors.golden,
                              fontColor: AppColors.white,
                              borderRadiuss: w(12),
                              fontSize: w(16),
                              fontWeight: FontWeight.bold,
                            )
                            // Refresh Button
                            // SizedBox(
                            //   width: w(200),
                            //   height: h(50),
                            //   child: ElevatedButton.icon(
                            //     onPressed: () =>
                            //         _handleRefresh(connectivityController),
                            //     icon: Icon(
                            //       Icons.refresh,
                            //       color: AppColors.white,
                            //       size: w(20),
                            //     ),
                            //     label: Text(
                            //       "Retry",
                            //       style: TextStyle(
                            //         color: AppColors.white,
                            //         fontSize: w(16),
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //     style: ElevatedButton.styleFrom(
                            //       backgroundColor: AppColors.primary,
                            //       elevation: 0,
                            //       shape: RoundedRectangleBorder(
                            //         borderRadius: BorderRadius.circular(
                            //           w(12),
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
