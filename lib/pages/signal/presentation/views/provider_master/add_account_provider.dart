import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/footer_tnc_widget.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class AddAccountProvider extends GetView<ProviderMasterController> {
  const AddAccountProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Master Signal'.tr),
      body: _buildBody(),
      bottomNavigationBar: [
        FooterTncWidget(
          onTap: () => controller.onTapTermShow(),
        ),
        const SizedBox(height: 16),
        Obx(
          () {
            final canSubmit = controller.canSubmit.value;
            return DefaultSubmitButton(
              label: 'btnSubmit'.tr,
              isLoading: controller.isLoading.value,
              onTap:
                  canSubmit ? () => controller.registerSignalProvider() : null,
            );
          },
        ),
      ].toColumn(
        mainAxisSize: MainAxisSize.min,
      ),
    );
  }

  Widget _buildBody() {
    return Form(
      onChanged: () => controller.validateForm(),
      key: controller.formKey,
      child: ListView(
        children: [
          TextFormField(
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.nicknameLabel'.tr,
              hintText: 'form.nicknameHint'.tr,
              isDense: true,
            ),
            controller: controller.nickNameCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ).padding(bottom: 10, top: 16, right: 16, left: 16),
          TextFormField(
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.bioLabel'.tr,
              hintText: 'form.bioHint'.tr,
              isDense: true,
            ),
            controller: controller.bioCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            minLines: 1,
            maxLines: 4,
          ).padding(bottom: 10, right: 16, left: 16),
          DefaultMenuItem(
            titleText: 'label.uploadPhoto'.tr,
            onTap: () => controller.changeImageByGallery(),
            trailingWidget: SvgPicture.asset(
              Assets.lIconlyDownload,
            ),
          ),
          Center(
            child: Obx(
              () => (controller.photoPath.value != '')
                  ? DefaultImageFile(
                      file: File(controller.photoPath.value),
                      width: 200,
                      height: 200,
                    )
                  : Container(),
            ).marginOnly(top: 16),
          ),
          Obx(
            () => __buildOption(
              label: 'label.signal.account.type'.tr,
              value: controller.selectedOption,
              listOption: controller.signalProviderType,
            ).padding(bottom: 10, horizontal: 16),
          ),
          Obx(
            () => Visibility(
              visible: controller.selectedOption.value == 2,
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
                  const min = 1.0;
                  final isPremium = controller.selectedOption.value == 2;
                  final isBelowMin = (double.tryParse(val ?? '0') ?? 0) < min;

                  if (isPremium && isBelowMin) {
                    return 'signal.subscribeFee.min'.trParams({'min': '$min'});
                  }

                  return null;
                },
              ).padding(bottom: 10, horizontal: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget __buildOption({
    required String label,
    required Rxn<int> value,
    required List<ItemEntity> listOption,
  }) {
    return RadioGroup(
      label: label,
      children: List.generate(
        listOption.length,
        (index) {
          final currItem = listOption[index];
          return DefaultRadio<int>(
            label: currItem.name,
            value: currItem.id,
            groupValue: value.value,
            onChanged: (v) => value.value = v,
          );
        },
      ).toList(),
    );
  }
}
