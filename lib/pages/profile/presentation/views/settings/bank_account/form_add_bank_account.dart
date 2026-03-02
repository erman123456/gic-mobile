import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_bank_account_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class FormAddBankAccount extends GetView<ProfileBankAccountController> {
  const FormAddBankAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'btnAddAccount'.tr),
      body: Obx(
        () => _buildBody().scrollable(),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          isLoading: controller.isLoading.value,
          label: 'btnAddAccount'.tr,
          onTap: controller.canSubmit.value
              ? () => controller.addBankAccount()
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
        // FullScreenSelect<int>(
        //   isSearchable: true,
        //   isRequired: false,
        //   withBtnSelect: false,
        //   titleText: 'btnSelectBank'.tr,
        //   titleTextStyle: GicTextStyle.body4,
        //   btnSelectText: 'btnSelectBank'.tr,
        //   currentItem: controller.rekeningSelection.value,
        //   items: controller.rekeningSelectionList,
        //   onChanged: (value) => controller.rekeningSelection.value = value,
        // ),
        Form(
          key: controller.formKey,
          onChanged: () => controller.validateForm(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                initialValue: UserInfoUtils().fullName,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'withdraw.label.recipientName'.tr,
                  hintText: 'form.identityVerify.nameHint'.tr,
                  isDense: true,
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(top: 20),
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'withdraw.label.bankAccount'.tr,
                  hintText: 'form.identityVerify.numberHint'.tr,
                  isDense: true,
                ),
                controller: controller.bankNumber,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(top: 20),
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: 'withdraw.label.bankBranch'.tr,
                  hintText: ''.tr,
                  isDense: true,
                ),
                controller: controller.bankCity,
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
