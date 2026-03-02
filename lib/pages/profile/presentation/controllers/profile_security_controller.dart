import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/data/repo/security_repository.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/biometric_services.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfileSecurityController extends GetxController {
  final box = Hive.box('gic');

  final isBiometricsActive = false.obs;

  final pinStatus = Rxn<bool>();

  // repo Api
  final ISecurityRepository securityRepo;

  ProfileSecurityController({required this.securityRepo});

  @override
  Future<void> onInit() async {
    isBiometricsActive.value = box.get(PrefKey.isBiometricsActive) ?? false;

    box.watch(key: PrefKey.isPinActive).listen((event) {
      pinStatus.value = event.value;
    });

    UserInfoUtils().updateLocalUserInfo();

    super.onInit();
  }

  void onTapPin() {
    ProfileRoutes.goToStatusPin();
  }

  void onTapChangePassword() {
    ProfileRoutes.goToChangePassword();
  }

  void onTapDeleteAccount() {
    ProfileRoutes.goToDeleteAccount();
  }

  Future<void> setBiometrics(val) async {
    AnalyticsHandler.logEvent(name: 'trc_security_smartlock');

    final isDeviceSupported = await BiometricServices.isDeviceSupported;
    if (box.get(PrefKey.isPinActive)) {
      if (isDeviceSupported) {
        isBiometricsActive.value = val;
        box.put(PrefKey.isBiometricsActive, val);
        return;
      }

      errorSnackbar('message.noBiometrics'.tr);
      return;
    }

    errorSnackbar('message.pin.requiredPin'.tr);
  }
}
