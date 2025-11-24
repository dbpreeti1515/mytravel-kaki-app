import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:my_travel_kaki_app/features/profile/models/common_models/cms_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';
import 'package:my_travel_kaki_app/utils/components/routes/routes_const.dart';

class CmsController extends GetxController {
  RxString cmsPrivacyHtmlData = ''.obs;
  RxString cmsTermAndConditionHtmlData = ''.obs;

  final ProfileRepo profileRepo = ProfileRepo();

  Future<void> privacyPolicy(BuildContext context) async {
    context.pushNamed(RouteConstants.privacyPolicy);
    context.loaderOverlay.show();

    try {
      final response = await profileRepo.getPrivacyPolicy();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsPrivacyHtmlData.value = model.data!;

        // Fluttertoast.showToast(
        //   msg: model.message ?? 'Page fetched successfully.',
        //   backgroundColor: AppColors.green,
        //   textColor: Colors.white,
        // );
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");

      // Fluttertoast.showToast(
      //   msg: e.toString().replaceAll("Error During Communication", '').trim(),
      //   backgroundColor: AppColors.redColor,
      //   textColor: Colors.white,
      // );
    } finally {
      context.loaderOverlay.hide();
    }
  }

  Future<void> termAndCondition(BuildContext context) async {
    context.pushNamed(RouteConstants.termsNConditon);
    context.loaderOverlay.show();

    try {
      final response = await profileRepo.getTermAndCondition();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsTermAndConditionHtmlData.value = model.data!;
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      context.loaderOverlay.hide();
    }
  }
}
