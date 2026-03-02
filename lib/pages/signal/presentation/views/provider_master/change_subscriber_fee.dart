import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

import 'footer_tnc_widget.dart';

class ChangeSubscriberFee extends GetView<ProviderMasterDetailController> {
  const ChangeSubscriberFee({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'btnChangeSubscriberFee'.tr),
      body: Obx(
        () => controller.isLoading.value
            ? const CircularProgressIndicator().center()
            : _buildBody(),
      ),
      bottomNavigationBar: [
        FooterTncWidget(
          onTap: () => controller.onTapTermShow(),
        ),
        const SizedBox(height: 6),
        Obx(() {
          final canSubmit = controller.canSubmit.value;
          return DefaultSubmitButton(
            label: 'btnUpdate'.tr,
            isLoading: controller.isLoading.value,
            onTap: canSubmit ? () => controller.updateProviderFee() : null,
          );
        }),
      ].toColumn(mainAxisSize: MainAxisSize.min),
    );
  }

  Widget _buildBody() {
    return Form(
      onChanged: () => controller.validateForm(),
      key: controller.formKey,
      child: Column(
        children: [
          __buildOption(
            label: 'label.signal.account.type'.tr,
            value: controller.selectedSignalOption,
            listOption: controller.signalProviderType,
          ),
          const SizedBox(height: 6),
          Obx(
            () => Visibility(
              visible: controller.selectedSignalOption.value == 2,
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'socialTrade.followingList.subFee'.tr,
                  isDense: true,
                ),
                controller: controller.feeSubscriberCtrl,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                inputFormatters: [CommaTextInputFormatter()],
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (val) {
                  const min = 0.1;
                  final isPremium = controller.selectedSignalOption.value == 2;
                  final isBelowMin = (double.tryParse(val ?? '0') ?? 0) < min;

                  if (isPremium && isBelowMin) {
                    return 'signal.subscribeFee.min'.trParams({'min': '$min'});
                  }
                  return null;
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          Obx(
            () => GuideInfoWidget(guideInfo: controller.changeFeeInfo.value),
          ),
        ],
      ),
    ).padding(bottom: 10, horizontal: 16);
  }

  Widget __buildOption({
    required String label,
    required Rxn<int> value,
    required List<ItemEntity> listOption,
  }) {
    return Obx(
      () => RadioGroup(
        label: label,
        children: List.generate(
          listOption.length,
          (index) {
            final currItem = listOption[index];
            return DefaultRadio<int>(
              label: currItem.name,
              value: currItem.id,
              groupValue: value.value,
              onChanged: (v) => controller.onChangeProviderType(v),
              // errorSnackbar('message.signalAccountTypeValidate'.tr),
            );
          },
        ).toList(),
      ),
    );
  }
}
