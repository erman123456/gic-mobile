import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/delete_account_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class DeleteAccountReasonView extends GetView<DeleteAccountController> {
  const DeleteAccountReasonView({Key? key}) : super(key: key);

  static const outlineInputBorder = OutlineInputBorder(
    borderSide: BorderSide(color: GicColors.black4),
    borderRadius: BorderRadius.zero,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.security.deleteAccount'.tr),
      body: _buildBody().safeArea(),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'profile.security.deleteAccount.reasonBtnInput'.tr,
        onTap: () {
          if (!(controller.reasonFormKey.currentState?.validate() ?? false)) {
            return;
          }

          controller.verifyOtp();
        },
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'profile.security.deleteAccount.reason'.tr,
          style: GicTextStyle.h6,
          textAlign: TextAlign.center,
        ).padding(horizontal: 32),
        const SizedBox(height: 16),
        Form(
          key: controller.reasonFormKey,
          child: TextFormField(
            controller: controller.reasonCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: FormUtils.requiredValidation,
            maxLines: 3,
            decoration: InputDecoration(
              border: outlineInputBorder,
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: GicColors.orange1, width: 2),
                borderRadius: BorderRadius.zero,
              ),
              hintText: 'profile.security.deleteAccount.reasonInput'.tr,
            ),
          ),
        ),
        const SizedBox(height: 32),
        const DefaultImageAsset(asset: Assets.panaIllustMailbox, height: 180),
      ],
    ).padding(all: 16);
  }
}
