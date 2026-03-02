import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/login/presentation/controllers/login_controllers.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/empty_app_bar.dart';

class ResetPasswordView extends GetView<LoginController> {
  const ResetPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EmptyAppBar(),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'auth.forgotPassword.title'.tr,
          style: GicTextStyle.h4.copyWith(color: GicColors.black1),
        ),
        const SizedBox(height: 12),
        Text(
          'auth.forgotPassword.subtitle'.tr,
          style: GicTextStyle.label,
        ),
        const SizedBox(height: 18),
        Form(
          key: controller.resetPassFormKey,
          child: DefaultTextFormField(
            controller: controller.resetPassEmailCtrl,
            labelText: 'form.emailLabel'.tr,
            hintText: 'form.emailHint'.tr,
            validator: FormUtils.emailValidation,
            inputType: TextInputType.emailAddress,
            autofocus: true,
            onChanged: (_) => controller.validateResetPassword(),
            showAsterisk: false,
          ),
        ),
        const SizedBox(height: 24),
        Obx(
          () => DefaultSubmitButton(
            noPadding: true,
            label: 'btnSend'.tr,
            isLoading: controller.isResetPassLoading.value,
            onTap: controller.isResetPassValid.isTrue
                ? () => controller.resetPassword()
                : null,
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16);
  }
}
