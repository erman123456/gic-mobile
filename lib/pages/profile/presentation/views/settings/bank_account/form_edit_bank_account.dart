import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_bank_account_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class FormEditBankAccount extends GetView<ProfileBankAccountController> {
  const FormEditBankAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'btnEditAccount'.tr),
      body: Obx(
        () => _buildBody().scrollable(),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          isLoading: controller.isLoading.value,
          label: 'btnEditAccount'.tr,
          onTap: controller.canSubmit.value
              ? () => controller.editBankAccount()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultMenuItem(
          titleText: 'btnSelectBank'.tr,
          trailingText: controller
              .selectedRekening.value?.bankName
              .toString() ??
              'btnSelectBank'.tr,
          onTap: () => controller.onTapSelectBank(),
        ),
        Form(
          key: controller.formKeyEdit,
          onChanged: () => controller.validateFormEdit(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                readOnly: true,
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: 'withdraw.label.recipientName'.tr,
                  hintText: 'form.identityVerify.nameHint'.tr,
                  isDense: true,
                ),
                controller: controller.bankNameEdit,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(top: 20),
              TextFormField(
                keyboardType: TextInputType.number,
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: 'withdraw.label.bankAccount'.tr,
                  hintText: 'form.identityVerify.numberHint'.tr,
                  isDense: true,
                ),
                controller: controller.bankNumberEdit,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(top: 20),
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: 'withdraw.label.bankBranch'.tr,
                  isDense: true,
                ),
                controller: controller.bankCityEdit,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(top: 20),
            ],
          ),
        ).padding(horizontal: 16, bottom: 20),
        Obx(
          () => controller.infoBankKyc.value == null
              ? const CircularProgressIndicator().center()
              : GuideInfoWidget(guideInfo: controller.infoBankKyc.value)
                  .padding(top: 20, left: 16),
        ),
      ],
    );
  }
}
