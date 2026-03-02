import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/pin/data/pin_repository.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_security_controller.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class PinConfigureController extends GetxController {
  final box = Hive.box('gic');
  TextEditingController pinCtrl = TextEditingController();
  final pinTemp = ''.obs; // untuk konfirmasi saat set PIN

  final isLoadingPinStatus = false.obs;
  final pinStatus = false.obs;

  final IPinRepository repo;

  PinConfigureController(this.repo);

  @override
  void onInit() {
    AnalyticsHandler.logEvent(name: 'trc_security_pin');
    box.watch(key: PrefKey.isPinActive).listen((event) {
      pinStatus.value = event.value;
    });

    updatePinStatus();

    super.onInit();
  }

  Future<void> updatePinStatus() async {
    isLoadingPinStatus.value = true;
    await UserInfoUtils().updateLocalUserInfo();
    isLoadingPinStatus.value = false;
  }

  Future<void> changePinStatus() async {
    if (!UserInfoUtils().isPinActive) {
      ProfileRoutes.goToSet();
      pinCtrl.dispose();
      pinTemp.value = '';
      pinCtrl = TextEditingController();
      pinCtrl.text = '';
    } else {
      final res = await repo.switchPinStatus();
      res.fold(
        (l) => errorSnackbar(l),
        (r) => null,
      );
      box.put(PrefKey.isBiometricsActive, false);
      Utils.isControllerRegisteredThen<ProfileSecurityController>((ctrl) {
        ctrl.onInit();
      });
      updatePinStatus();
    }
  }

  void setPinBeforeConfirmation(String value) {
    pinTemp.value = value;
    pinCtrl.text = '';
  }

  Future<void> setPin(String value) async {
    if (pinTemp.value == value) {
      final res = await repo.setPin(value);
      res.fold(
        (l) => errorSnackbar(l),
        (r) async {
          await UserInfoUtils().updateLocalUserInfo();
          Get.back();
        },
      );
    } else {
      errorSnackbar('form.error.pinNotSame'.tr);
      pinTemp.value = '';
      pinCtrl.text = '';
    }
  }
}
