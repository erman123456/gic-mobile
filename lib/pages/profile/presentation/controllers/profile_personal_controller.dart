import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/data/repo/profile_repository.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/kyc_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfilePersonalController extends GetxController {
  final isLoading = true.obs;

  // untuk halaman informasi pribadi
  final box = Hive.box('gic');
  final _userInfo = UserInfoUtils();
  final isEmailVerified = false.obs;
  final isOtpVerified = false.obs;
  final kycStatus = 0.obs;

  final IProfileRepository profileRepo;

  ProfilePersonalController(this.profileRepo);

  @override
  void onInit() {
    box.watch().listen((_) {
      isEmailVerified.value = _userInfo.isEmailVerified;
      isOtpVerified.value = _userInfo.isOtpVerified;
      kycStatus.value = _userInfo.kycStatus;
    });

    updateUserInfo();

    super.onInit();
  }

  Future<void> updateUserInfo() async {
    isLoading.value = true;
    await _userInfo.updateLocalUserInfo();
    isLoading.value = false;
  }

  Future<void> onTapEmailVerification() async {
    if (!isEmailVerified.value) {
      Get.offAndToNamed(Routes.emailVerification);
    }
  }

  Future<void> onTapVerificationOtp() async {
    if (!isOtpVerified.value) {
      Get.toNamed(Routes.otpVerification);
    }
  }

  // a.k.a KYC
  void onTapIdentityVerify() {
    if (!UserInfoUtils().isOtpVerified) {
      errorSnackbar('profile.doOtpFirst'.tr);
      return;
    }

    if ([formStatusAccepted, formStatusProcessing].contains(kycStatus.value)) {
      KycRoutes.goToPreview();
      return;
    }

    if ([formStatusEmpty, formStatusRejected].contains(kycStatus.value)) {
      KycRoutes.goToMain();
    }
  }
}
