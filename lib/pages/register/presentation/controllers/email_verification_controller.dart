import 'dart:async';

import 'package:get/get.dart';
import 'package:gic_mobile/pages/register/data/register_repository.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class EmailVerificationController extends GetxController {
  final userInfo = UserInfoUtils();

  final timer = 0.obs;
  final email = ''.obs;

  final isResending = false.obs;

  late final Timer checkStatusTimer;

  final IRegisterRepository repo;

  EmailVerificationController(this.repo);

  @override
  void onInit() {
    email.value = userInfo.email ?? '';

    checkStatusTimer = Timer.periodic(
      const Duration(seconds: 1),
      (t) {
        if (userInfo.isEmailVerified) {
          t.cancel();
          if (Get.currentRoute != Routes.otpVerification) {
            Get.offAndToNamed(Routes.otpVerification);
          }
        }
      },
    );

    super.onInit();
  }

  @override
  void onClose() {
    timer.close();
    checkStatusTimer.cancel();

    super.onClose();
  }

  void startTimer() {
    timer.value = 60;

    Timer.periodic(
      const Duration(seconds: 1),
      (Timer t) {
        if (timer.value == 0) {
          t.cancel();
        } else {
          timer.value--;
        }
      },
    );
  }

  Future<void> onTapResending() async {
    isResending.value = true;
    final res = await repo.resendActivation();
    isResending.value = false;

    res.fold((l) => errorSnackbar(l), (r) => startTimer());
  }
}
