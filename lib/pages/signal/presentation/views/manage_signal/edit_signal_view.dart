import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/manage_signal_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class EditSignalView extends GetView<ManageSignalController> {
  const EditSignalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Master Signal'.tr),
      body: Obx(
        () => _buildBody(),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnUpdate'.tr,
          isLoading: controller.isLoading.value,
          onTap: () => controller.signalPostUpdate(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final listOption = controller.signalType.value;
    return Form(
      onChanged: () => controller.validateForm(),
      key: controller.formKey,
      child: SingleChildScrollView(
        child: [
          TextFormField(
            minLines: 1,
            maxLines: null,
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.createSignal.title'.tr,
              isDense: true,
            ),
            controller: controller.signalTitleCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ).padding(bottom: 10, top: 16, right: 16, left: 16),
          Visibility(
            visible: controller.signalType.value.isNotEmpty ? true : false,
            child: __buildOption(
                    label: 'label.signal.type'.tr,
                    value: controller.selectedOption,
                    listOption: listOption)
                .padding(bottom: 10, horizontal: 16),
          ),
          FullScreenSelect<int>(
            isSearchable: true,
            isRequired: true,
            isTrailingTextColor: true,
            titleText: 'label.pairSelection'.tr,
            btnSelectText: 'label.pairSelection'.tr,
            currentItem: controller.pairSelection.value,
            items: controller.pairSelectionList,
            onChanged: (value) => controller.pairSelection.value = value,
          ),
          TextFormField(
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.createSignal.openPrice'.tr,
              isDense: true,
            ),
            controller: controller.signalOpenPositionCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ).padding(bottom: 10, right: 16, left: 16),
          TextFormField(
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.createSignal.takeProfit'.tr,
              isDense: true,
            ),
            controller: controller.signalTKCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ).padding(bottom: 10, right: 16, left: 16),
          TextFormField(
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.createSignal.stopLoss'.tr,
              isDense: true,
            ),
            controller: controller.signalSLCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ).padding(bottom: 10, right: 16, left: 16),
          DefaultMenuItem(
            titleText: 'label.uploadPhotoChart'.tr,
            onTap: () => controller.changeImageByGallery(),
            trailingWidget: SvgPicture.asset(
              Assets.lIconlyDownload,
              colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
            ),
          ),
          Obx(
            () => (controller.signalImageThumbnail.isNotEmpty)
                ? DefaultImageNetwork(
                    imageUrl: controller.signalImageThumbnail.value,
                    width: 200,
                    height: 200)
                : (controller.photoPath.value != '')
                    ? DefaultImageFile(
                        file: File(controller.photoPath.value),
                        width: 200,
                        height: 200,
                      )
                    : Container(),
          ).marginOnly(top: 16).center(),
          TextFormField(
            minLines: 2,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            maxLines: null,
            validator: (value) => FormUtils.requiredValidation(value),
            decoration: InputDecoration(
              labelText: 'form.createSignal.description'.tr,
              isDense: true,
            ),
            controller: controller.signalBodyCtrl,
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ).padding(bottom: 10, right: 16, left: 16),
          Obx(
            () => controller.signalCreateInfo.value == null
                ? const CircularProgressIndicator().center()
                : GuideInfoWidget(guideInfo: controller.signalCreateInfo.value)
                    .padding(top: 20, left: 16),
          ),
        ].toColumn(),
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
            onChanged: (v) => controller.onChangeAction(v),
          );
        },
      ).toList(),
    );
  }
}
