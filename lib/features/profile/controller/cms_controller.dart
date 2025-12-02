import 'dart:developer';
import 'package:get/get.dart';
import 'package:my_travel_kaki_app/features/profile/models/common_models/cms_model.dart';
import 'package:my_travel_kaki_app/features/profile/repositories/profile_repo.dart';

class CmsController extends GetxController {
  // final BuildContext? context;
  // CmsController({this.context});
  RxString cmsPrivacyHtmlData = ''.obs;
  RxString cmsTermAndConditionHtmlData = ''.obs;
  RxString cmsRefundPolicyHtmlData = ''.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    privacyPolicy();
    termAndCondition();
    refundPolicy();
  }

  final ProfileRepo profileRepo = ProfileRepo();

  Future<void> privacyPolicy() async {
    // context.pushNamed(RouteConstants.privacyPolicy);
    // context?.loaderOverlay.show();
    isLoading.value = true;

    try {
      final response = await profileRepo.getPrivacyPolicy();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsPrivacyHtmlData.value = model.data!;
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      // context?.loaderOverlay.hide();
      isLoading.value = false;
    }
  }

  Future<void> termAndCondition() async {
    // context?.pushNamed(RouteConstants.termsNConditon);
    // context?.loaderOverlay.show();

    isLoading.value = true;

    try {
      final response = await profileRepo.getTermAndCondition();
      final model = CMSModel.fromJson(response);

      if (model.status == true && model.data != null) {
        cmsTermAndConditionHtmlData.value = model.data!;
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      // context?.loaderOverlay.hide();
      isLoading.value = false;
    }
  }

  // for Refund Policy
  Future<void> refundPolicy() async {
    // context?.pushNamed(RouteConstants.refundPolicy);
    // context?.loaderOverlay.show();

    isLoading.value = true;

    try {
      final response = await profileRepo.getRefundPolicy();

      if (response['status'] == true && response['data'] != null) {
        cmsRefundPolicyHtmlData.value = response['data'];
      }
    } catch (e, stackTrace) {
      log("************************${e.toString()} ${stackTrace.toString()}");
    } finally {
      // context?.loaderOverlay.hide();
      isLoading.value = false;
    }
  }
}
