import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_travel_kaki_app/features/notification/controllers/notification_screen_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/cms_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/edit_profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/controller/profile_controller.dart';
import 'package:my_travel_kaki_app/features/profile/view/screen/guest_profile.dart';
import 'package:my_travel_kaki_app/features/profile/view/widgets/profile_bottomsheet.dart';
import 'package:my_travel_kaki_app/utils/components/image/app_cache_image.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';
import 'package:my_travel_kaki_app/utils/constants/app_images.dart';
import 'package:my_travel_kaki_app/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/app_text.dart';
import '../../../../utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../utils/constants/app_svgs.dart';
import '../../../../utils/helper/guest_helper.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final EditProfileController controller = Get.put(EditProfileController());
  final ProfileController profileController = Get.put(ProfileController());
  final NotificationScreenController notificationScreenController =
      Get.put(NotificationScreenController());
  final CmsController cmsController = Get.put(CmsController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    final List<ProfileItemModel> items = [
      ProfileItemModel(
          icon: AppSvgs.profileUnselected,
          label: "Personal Info",
          onTap: () {
            context.pushNamed(RouteConstants.editProfile);
          }),
      ProfileItemModel(
          icon: AppSvgs.filterIcon,
          label: "Travel Preferences",
          onTap: () {
            context.pushNamed(RouteConstants.editPreference);
          }),
      ProfileItemModel(
          icon: AppSvgs.notificationOutlineIcon,
          label: "Notifications",
          onTap: () {
            context.pushNamed(RouteConstants.notification);
          }),
      ProfileItemModel(
          icon: AppSvgs.likeIcon,
          label: "Help & Support",
          onTap: () {
            context.pushNamed(RouteConstants.helpSupport);
          }),
      ProfileItemModel(
          icon: AppSvgs.refundPolicy,
          label: "Refund Policy",
          onTap: () {
            context.pushNamed(RouteConstants.refundPolicy);
          }),
      ProfileItemModel(
          icon: AppSvgs.bookIcon,
          label: "Terms and Conditions",
          onTap: () {
            context.pushNamed(RouteConstants.termsNConditon);
          }),
      ProfileItemModel(
          icon: AppSvgs.lockIcon,
          label: "Privacy Policy",
          onTap: () {
            context.pushNamed(RouteConstants.privacyPolicy);
          }),
      ProfileItemModel(
          icon: AppSvgs.logoutIcon,
          isLogoutDelete: true,
          label: "Logout",
          onTap: () {
            ProfileBottomSheets.showDeleteAccountBottomSheet(context,
                submitTap: () {
              controller.logOutAccount(context);
            },
                title: 'Account Logout!',
                message: 'Are you sure you want to Logout your profile? ',
                alertNote:
                    'You can log back in anytime to continue where you left off.');
          }),
      ProfileItemModel(
          icon: AppSvgs.deleteIcon,
          isLogoutDelete: true,
          label: "Delete Account",
          onTap: () {
            ProfileBottomSheets.showDeleteAccountBottomSheet(context,
                submitTap: () {
              controller.deleteAccount(context);
            },
                title: 'Account Delete !',
                message: 'Are you sure you want to delete your profile? ',
                alertNote:
                    'This action is irreversible and will permanently remove all your data from our platform.');
          }),
    ];

    // if (isGuest) {
    //   return Scaffold(
    //     backgroundColor: Colors.white,
    //     appBar: AppBar(
    //       elevation: 3,
    //       centerTitle: true,
    //       shadowColor: AppColors.grey.withAlpha((0.3 * 255).round()),
    //       title: AppTextPoppins(
    //         text: 'Profile',
    //         fontSize: AppSizer.fontSize18,
    //         fontWeight: FontWeight.w600,
    //         color: AppColors.black,
    //       ),
    //     ),
    //     body: const GuestProfileView(),
    //   );
    // }

    return Obx(() {
      final bool isGuest = GuestHelper.isGuest();
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: isGuest
            ? AppBar(
                elevation: 3,
                centerTitle: true,
                shadowColor: AppColors.grey.withAlpha((0.3 * 255).round()),
                title: AppTextPoppins(
                  text: 'Profile',
                  fontSize: AppSizer.fontSize18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              )
            : AppBar(
                shadowColor: AppColors.grey.withAlpha((0.3 * 255).round()),
                elevation: 3,
                centerTitle: true,
                toolbarHeight: height * 0.25,
                title: ProfileHeader(),
              ),
        body: isGuest
            ? const GuestProfileView()
            : SafeArea(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => SizedBox(height: height * 0.015),
                  itemBuilder: (_, index) {
                    final item = items[index];
                    return Column(
                      children: [
                        SizedBox(height: height * 0.015),
                        MenuTile(item: item),
                      ],
                    );
                  },
                ),
              ),
      );
    });
  }
}

class MenuTile extends StatelessWidget {
  final ProfileItemModel item;
  final double? height;
  const MenuTile({super.key, required this.item, this.height});

  @override
  Widget build(BuildContext context) {
    // final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: item.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Color(0xFFE8ECEC), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          minTileHeight: height,
          leading: SvgPicture.asset(
            item.icon,
          ),
          title: AppTextPoppins(
            text: item.label,
            fontSize: width * 0.036,
            fontWeight: FontWeight.w500,
            color: item.isLogoutDelete != null && item.isLogoutDelete == true
                ? AppColors.errorColor
                : Colors.black,
          ),
          trailing: item.isLogoutDelete != null && item.isLogoutDelete == false
              ? const Icon(Icons.arrow_forward_ios_rounded, size: 14)
              : SizedBox(),
          onTap: item.onTap,
        ),
      ),
    );
  }
}

class ProfileItemModel {
  final String icon;
  final String label;
  final bool? isLogoutDelete;
  final GestureTapCallback? onTap;

  ProfileItemModel({
    required this.icon,
    required this.onTap,
    this.isLogoutDelete = false,
    required this.label,
  });
}

class ProfileHeader extends StatelessWidget {
  ProfileHeader({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        SizedBox(height: height * 0.02),
        Obx(() {
          final user = controller.userData.value;

          return Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (user!.profilePhoto!.isEmpty) return;
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    barrierColor: Colors.black.withValues(
                      alpha: 0.6,
                    ),
                    builder: (_) {
                      return Scaffold(
                        backgroundColor: Colors.transparent,
                        body: Stack(
                          children: [
                            SizedBox.expand(
                              child: InteractiveViewer(
                                minScale: 1,
                                maxScale: 4,
                                child: CacheImage(
                                  image: user.profilePhoto.toString(),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Positioned(
                              top: MediaQuery.of(context).padding.top + 12,
                              right: 16,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.darkGreen],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: (user?.profilePhoto != null &&
                              user!.profilePhoto!.isNotEmpty)
                          ? CacheImage(
                              image: user.profilePhoto.toString(),
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              AppImages.dummyImage,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 4,
                child: InkWell(
                  onTap: () => ProfileBottomSheets.showImagePickerBottomSheet(
                    context,
                    cameraTap: () {
                      context.pop();
                      controller.pickImages(context, ImageSource.camera);
                    },
                    galleryTap: () {
                      context.pop();
                      controller.pickImages(context, ImageSource.gallery);
                    },
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white,
                      border: Border.all(color: AppColors.white, width: 2),
                    ),
                    child: SvgPicture.asset(
                      AppSvgs.editIcon,
                      width: width * 0.06,
                      height: height * 0.03,
                      colorFilter: ColorFilter.mode(
                        AppColors.black,
                        BlendMode.srcIn,
                      ),
                      placeholderBuilder: (context) => const Icon(
                        Icons.edit_outlined,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
        SizedBox(height: height * 0.01),
        Obx(() {
          final user = controller.userData.value;
          if (user == null) return const CircularProgressIndicator();

          return Column(
            children: [
              AppTextInter(
                text: user.name ?? '',
                color: Colors.black,
                fontSize: width * 0.041,
                fontWeight: FontWeight.w600,
              ),
              AppTextInter(
                text: user.email ?? '',
                color: AppColors.black,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w400,
              ),
            ],
          );
        }),
      ],
    );
  }
}
