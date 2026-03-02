import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/kyc/presentation/controllers/kyc_preview_controller.dart';
import 'package:gic_mobile/shared/widget/card_expansion_tile.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_select_check.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:styled_widget/styled_widget.dart';

class KycPreviewView extends GetView<KycPreviewController> {
  const KycPreviewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.identity'.tr),
      body: _buildBody().safeArea().scrollable(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(
          () => DefaultSelectCheck<int>(
            titleText: 'profile.identityVerify.selectIdentity'.tr,
            currentItem: controller.idType.value,
            items: controller.idTypeList.toList(),
            onChanged: (_) {},
            isEnabled: false,
          ),
        ).padding(all: 16),
        DefaultTextFormField(
          labelText: 'form.identityVerify.numberLabel'.tr,
          hintText: 'form.identityVerify.numberHint'.tr,
          controller: controller.idNumberCtrl,
          showAsterisk: false,
          isReadOnly: true,
        ).padding(horizontal: 16, vertical: 12),
        DefaultTextFormField(
          labelText: 'form.identityVerify.nameLabel'.tr,
          hintText: 'form.identityVerify.nameHint'.tr,
          controller: controller.idNameCtrl,
          showAsterisk: false,
          isReadOnly: true,
        ).padding(horizontal: 16, bottom: 16),
        CardExpansionTile(
          title: 'profile.identityVerify.scan'.tr,
          isRounded: false,
          isDefaultExpanded: true,
          noBorder: true,
          children: [
            Obx(
              () {
                if (controller.identityUrl.isEmpty) {
                  return const DefaultShimmer(height: 200);
                }

                return DefaultImageNetwork(
                  imageUrl: controller.identityUrl.value,
                  fit: BoxFit.contain,
                  height: 200,
                  showImagePreviewOnTap: true,
                );
              },
            ).padding(horizontal: 18, bottom: 12),
          ],
        ),
        CardExpansionTile(
          title: 'profile.identityVerify.scan.selfie'.tr,
          isRounded: false,
          isDefaultExpanded: true,
          noBorder: true,
          children: [
            Obx(
              () {
                if (controller.selfieUrl.isEmpty) {
                  return const DefaultShimmer(height: 200);
                }

                return DefaultImageNetwork(
                  imageUrl: controller.selfieUrl.value,
                  fit: BoxFit.contain,
                  height: 200,
                  showImagePreviewOnTap: true,
                );
              },
            ).padding(horizontal: 18, bottom: 12),
          ],
        ),
      ],
    );
  }
}
