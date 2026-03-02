import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_detail_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

import 'footer_tnc_widget.dart';

class EditAccountProvider extends GetView<ProviderMasterDetailController> {
  const EditAccountProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Master Signal'.tr),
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
            onTap: canSubmit ? () => controller.updateProviderProfile() : null,
          );
        }),
      ].toColumn(mainAxisSize: MainAxisSize.min),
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
          Obx(
            () => (controller.displayImage.isNotEmpty)
                ? DefaultImageNetwork(
                    imageUrl: controller.displayImage.value,
                    width: 200,
                    height: 200,
                  )
                : (controller.photoPath.value != '')
                    ? DefaultImageFile(
                        file: File(controller.photoPath.value),
                        width: 200,
                        height: 200,
                      )
                    : Container(),
          ).marginOnly(top: 16).center(),
        ],
      ),
    );
  }
}
