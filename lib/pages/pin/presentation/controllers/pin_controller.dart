import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/pages/pin/data/pin_repository.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_controller.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/biometric_services.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class PinController extends GetxController {
  final pinCtrl = TextEditingController();
  final isDisableInputPin = false.obs;

  final IPinRepository repo;

  final box = Hive.box('gic');
  PinController(this.repo);

  @override
  void onInit() {
    if (box.get(PrefKey.isBiometricsActive) == true) {
      biometrics();
    }

    super.onInit();
  }

  Future<void> confirmPin(String pin) async {
    isDisableInputPin.value = true;
    final res = await repo.verifyPin(pin);

    res.fold(
      (l) async {
        pinCtrl.text = '';
        errorSnackbar(l);
        await Future.delayed(const Duration(seconds: 3));
        isDisableInputPin.value = false;
      },
      (r) {
        box.put(PrefKey.isPinUnlocked, true);

        Future.delayed(
          const Duration(milliseconds: 500),
          () => Get.back(),
        );
      },
    );
  }

  Future<void> logoutAndGoToLogin() async {
    Utils.isControllerRegisteredThen<ProfileController>(
      (ctrl) => ctrl.doLogout(),
    );

    await Utils.delay();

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
    Get.offNamedUntil(Routes.login, ModalRoute.withName(Routes.main));
  }

  Future<void> biometrics() async {
    BiometricServices.authenticate().then(
      (value) {
        if (value) {
          box.put(PrefKey.isPinUnlocked, true);
          box.put(PrefKey.isBiometricsActive, true);
          Future.delayed(
            const Duration(milliseconds: 500),
            () => Get.back(),
          );
        }
      },
    );
  }
}
