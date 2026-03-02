import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_password_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';

class ChangePassword extends GetView<ProfilePasswordController> {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.password'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnChangePassword'.tr,
          isLoading: controller.isLoading.value,
          onTap: controller.canSubmit.value
              ? () => controller.changePassword()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.only(bottom: 30),
              child: Text(
                'profile.changePassword.title'.tr,
                style: GicTextStyle.label.copyWith(
                  color: GicColors.red,
                ),
              ),
            ),
          ),
          Obx(
            () => Form(
              key: controller.formKey,
              onChanged: () => controller.validateForm(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PasswordFormField(
                    labelText: 'form.oldPasswordLabel'.tr,
                    hint: 'form.passwordHint'.tr,
                    controller: controller.oldPasswordCtrl,
                    errorText: controller.oldPasswordErrMsg.value,
                    onChanged: (value) =>
                        controller.oldPasswordErrMsg.value = null,
                  ),
                  PasswordFormField(
                    labelText: 'form.newPasswordLabel'.tr,
                    hint: 'form.passwordHint'.tr,
                    controller: controller.newPasswordCtrl,
                    errorText: controller.newPasswordErrMsg.value,
                    onChanged: (value) =>
                        controller.newPasswordErrMsg.value = null,
                    minLength: 8,
                  ).marginOnly(top: 30),
                ],
              ),
            ),
          ),
          Align(
            child: Container(
              margin: const EdgeInsets.only(top: 2),
              child: Text(
                'profile.changePassword.information'.tr,
                style: GicTextStyle.label.copyWith(color: GicColors.black3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
