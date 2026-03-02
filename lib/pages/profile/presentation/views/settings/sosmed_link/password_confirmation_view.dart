import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_sosmed_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class PasswordConfirmationView extends GetView<ProfileSettingSosmedController> {
  final int providerId;
  final formKey = GlobalKey<FormState>();

  PasswordConfirmationView({
    Key? key,
    required this.providerId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.sosmedAccount.setPassword'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'label.detach'.tr,
          isLoading: controller.isLoadingDetach.value,
          onTap: () {
            if (formKey.currentState?.validate() ?? false) {
              controller.detach(providerId: providerId);
            } else {
              errorSnackbar('form.error.validationFailed'.tr);
            }
          },
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          PasswordFormField(
            controller: controller.passwordCtrl,
            labelText: 'label.password'.tr,
            hint: 'form.passwordHint'.tr,
            minLength: AppConfigs.passwordLength,
          ),
          SizedBox(height: 16.h),
          PasswordFormField(
            controller: controller.passwordConfirmationCtrl,
            labelText: 'label.passwordConfirmation'.tr,
            hint: 'form.passwordHint'.tr,
            validator: (value) {
              if (value != controller.passwordCtrl.text) {
                return 'label.passwordConfirmation.notSame'.tr;
              }

              return null;
            },
          ),
        ],
      ),
    ).paddingSymmetric(
      horizontal: Dimens.horizontalPadding,
      vertical: Dimens.verticalPadding,
    );
  }
}
