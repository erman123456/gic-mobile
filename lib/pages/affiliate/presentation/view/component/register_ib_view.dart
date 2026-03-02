import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/register_ib_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class RegisterIbView extends GetView<RegisterIbController> {
  const RegisterIbView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'btnRegister'.tr),
      body: Form(
        key: controller.formKey,
        onChanged: () => controller.validateForm(),
        child: _body(),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              'affiliate.ibRegister.tnc.section1'.tr,
              'affiliate.ibRegister.tnc.section2'.tr,
              'affiliate.ibRegister.tnc.section3'.tr,
            ],
            onTaps: [null, () => controller.onTapShowTerms(), null],
          ),
          const SizedBox(height: 8),
          Obx(
            () => DefaultSubmitButton(
              label: 'btnSubmit'.tr,
              isLoading: controller.isLoadingSubmit.value,
              onTap: controller.canSubmit.value
                  ? () => controller.onRegisterIb()
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        Text(
          'affiliate.ibRegister.title'.tr,
          style: GicTextStyle.h5,
          textAlign: TextAlign.center,
        ).padding(horizontal: 16),
        const SizedBox(height: 8),
        Text(
          'affiliate.ibRegister.body'.tr,
          style: GicTextStyle.label,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        DefaultTextFormField(
          controller: controller.nameCtrl,
          isReadOnly: true,
          labelText: 'form.identityVerify.nameLabel'.tr,
        ),
        const SizedBox(height: 8),
        DefaultTextFormField(
          controller: controller.emailCtrl,
          isReadOnly: true,
          labelText: 'label.email'.tr,
        ),
        const SizedBox(height: 8),
        DefaultTextFormField(
          controller: controller.phoneCtrl,
          isReadOnly: true,
          labelText: 'label.phone'.tr,
        ),
        const SizedBox(height: 8),
        Obx(
          () => DefaultMenuItem(
            titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
            trailingText: controller.selectedTraderAccount.value?.accountNumber
                    .toString() ??
                'btnSelect'.tr,
            onTap: () async {
              await controller.onTapSelectAccountTrade();
              controller.validateForm();
            },
          ),
        ),
        Obx(
          () => RadioGroup(
            label: 'affiliate.ibRegister.getCustomer'.tr,
            isOneLine: true,
            children: List.generate(
              controller.listOptionGetCustomer.length,
              (index) {
                final currItem = controller.listOptionGetCustomer[index];
                return DefaultRadio<int>(
                  label: currItem.name,
                  value: currItem.id,
                  groupValue: controller.optionGetCustomer.value,
                  onChanged: (v) {
                    controller.optionGetCustomer.value = v;
                    controller.validateForm();
                  },
                );
              },
            ).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => RadioGroup(
            label: 'affiliate.ibRegister.customerEstimation'.tr,
            isOneLine: true,
            children: List.generate(
              controller.listOptionCustomerCount.length,
              (index) {
                final currItem = controller.listOptionCustomerCount[index];
                return DefaultRadio<int>(
                  label: currItem.name,
                  value: currItem.id,
                  groupValue: controller.optionCustomerCount.value,
                  onChanged: (v) {
                    controller.optionCustomerCount.value = v;
                    controller.validateForm();
                  },
                );
              },
            ).toList(),
          ),
        ),
        const SizedBox(height: 8),
        DefaultTextFormField(
          controller: controller.urlSosmedCtrl,
          labelText: 'affiliate.ibRegister.sosmedUrl'.tr,
          validator: (val) {
            return !GetUtils.isURL(val ?? '')
                ? 'form.error.urlInvalid'.tr
                : null;
          },
        ),
        const SizedBox(height: 8),
        DefaultTextFormField(
          controller: controller.promoCodeCtrl,
          isRequired: false,
          labelText: 'form.gicTrade.promoCode'.tr,
        ),
        const SizedBox(height: 8),
      ],
    ).padding(vertical: 16, horizontal: 16).scrollable();
  }
}
