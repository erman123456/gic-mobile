import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/pages/profile/data/repo/profile_repository.dart';
import 'package:gic_mobile/pages/profile/presentation/views/security/delete_account/delete_account_success_view.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/services/language_service.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/view/otp_verification_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class DeleteAccountController extends GetxController {
  final deleteInfo = Rxn<String>();

  final reasonFormKey = GlobalKey<FormState>();
  final reasonCtrl = TextEditingController();

  final IProfileRepository repo;

  DeleteAccountController(this.repo);

  @override
  void onInit() {
    loadDeleteInformation();

    super.onInit();
  }

  Future<void> loadDeleteInformation() async {
    final res = await repo.getDeleteAccountInfo();

    res.fold(
      (l) => errorSnackbar(l),
      (r) => deleteInfo.value = r.description,
    );
  }

  Future<void> verifyOtp() async {
    AnalyticsHandler.logEvent(name: 'trc_security_delete_account');

    Get.to(
      () => OtpVerificationView(
        appBarTitle: 'profile.security.deleteAccount.verifyOtp'.tr,
        btnVerifyColor: GicColors.red1,
        btnVerifyLabel: 'profile.security.deleteAccount.btnVerify'.tr,
        onTapSendEmail: () async {
          final res = await repo.sendOtpEmailDeleteAccount();
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendSms: () async {
          final res = await repo.sendOtpPhoneDeleteAccount(type: 2);
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapSendWa: () async {
          final res = await repo.sendOtpPhoneDeleteAccount(type: 1);
          return res.fold((l) => 1, (r) => r.expirationTime);
        },
        onTapVerify: (email, sms) async {
          final res = await repo.deleteUserAccount(
            smsOtpCode: sms,
            emailOtpCode: email,
            reason: reasonCtrl.text,
          );

          return res.fold(
            (l) {
              errorSnackbar(l?.message);
              return l?.dataFail;
            },
            (r) async {
              Get.find<LanguageService>().setToDefault();

              final tokenService = Get.find<AuthTokenService>();
              await tokenService.clearToken();

              UserInfoUtils().clearLocalUserInfo();

              Utils.isControllerRegisteredThen<MainController>(
                (ctrl) => ctrl.resetController(),
              );
              Utils.isControllerRegisteredThen<HomeController>(
                (ctrl) => ctrl.resetController(),
              );
              Utils.isControllerRegisteredThen<WalletController>(
                (ctrl) => ctrl.resetController(),
              );
              Utils.isControllerRegisteredThen<NotificationController>(
                (ctrl) => ctrl.resetController(),
              );

              Utils.getBackToMain(thenToHome: true);

              Get.to(() => const DeleteAccountSuccessView());
              return;
            },
          );
        },
      ),
    );
  }
}
