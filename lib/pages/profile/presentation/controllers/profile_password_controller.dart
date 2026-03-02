import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/profile/data/repo/security_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/change_password_fail_entity.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class ProfilePasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final canSubmit = false.obs;
  final isLoading = false.obs;
  final oldPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();

  final oldPasswordErrMsg = Rxn<String>();
  final newPasswordErrMsg = Rxn<String>();

  final ISecurityRepository repo;

  ProfilePasswordController(this.repo);

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    if (formValid) {
      canSubmit.value = true;
    }
  }

  Future<void> changePassword() async {
    final formValid = formKey.currentState?.validate() ?? false;
    if (!formValid) {
      errorSnackbar('form.error.notAllFilled'.tr);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_security_password');

    isLoading.value = true;
    final res = await repo.changePassword(
      oldPassword: oldPasswordCtrl.text,
      newPassword: newPasswordCtrl.text,
    );
    res.fold((l) {
      isLoading.value = false;
      if (l != null) {
        final dataFail = ChangePasswordFailEntity.fromJson(
          Utils.stringToJson(l.dataFail),
        );

        oldPasswordErrMsg.value = dataFail.oldPassword?.first;
        newPasswordErrMsg.value = dataFail.newPassword?.first;

        errorSnackbar(l.message);
      }
    }, (r) {
      isLoading.value = false;
      oldPasswordCtrl.clear();
      newPasswordCtrl.clear();

      Get.back();

      successSnackbar('form.success.changePassword'.tr);
    });
  }
}
