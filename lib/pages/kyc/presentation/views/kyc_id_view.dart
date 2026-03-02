import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/kyc/presentation/controllers/kyc_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_select_check.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

class KycIdView extends GetView<KycController> {
  const KycIdView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.identity'.tr),
      body: _buildBody().scrollable(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnSend'.tr,
          isLoading: controller.isSubmittingKyc.isTrue,
          onTap:
              controller.canSubmit.value ? () => controller.submitKyc() : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Form(
      key: controller.idFormKey,
      onChanged: () => controller.validateForm(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Obx(() {
            return Visibility(
              visible: controller.rejectedMessage.isNotEmpty ?? false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'kyc.rejectReason'.tr,
                    style: GicTextStyle.body2.copyWith(color: GicColors.red),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    controller.rejectedMessage.value ?? '',
                    style: GicTextStyle.body5,
                  ),
                ],
              )
                  .padding(horizontal: 8, vertical: 6)
                  .card(elevation: 4)
                  .padding(vertical: 4, horizontal: 12),
            );
          }),
          Obx(
            () => DefaultSelectCheck<int>(
              titleText: 'profile.identityVerify.selectIdentity'.tr,
              currentItem: controller.idType.value,
              items: controller.idTypeList.toList(),
              onChanged: (value) => controller.idType.value = value,
            ),
          ).padding(horizontal: 16, vertical: 16),
          Obx(
            () => DefaultTextFormField(
              labelText: 'form.identityVerify.numberLabel'.tr,
              hintText: 'form.identityVerify.numberHint'.tr,
              controller: controller.idNumberCtrl,
              onChanged: (_) => controller.idNumberError.value = null,
              errorText: controller.idNumberError.value,
              showAsterisk: false,
            ),
          ).paddingSymmetric(horizontal: 16),
          DefaultTextFormField(
            labelText: 'form.identityVerify.nameLabel'.tr,
            hintText: 'form.identityVerify.nameHint'.tr,
            controller: controller.idNameCtrl,
            showAsterisk: false,
          ).paddingSymmetric(horizontal: 16),
          const SizedBox(height: 21),
          const Divider(height: 1, color: GicColors.black4),
          Obx(
            () => DefaultMenuItem(
              titleText: 'profile.identityVerify.scan'.tr,
              isUploadImage: true,
              imagePath: controller.idPhotoPath.value,
              onTap: () => controller.scanId(),
            ),
          ),
          const Divider(height: 1, color: GicColors.black4),
          Obx(() {
            final sampleImage = controller.sampleImage.value;
            final guideId = controller.guideId.value;

            return _btnGuide(
              label: 'profile.identityVerify.scan.guideId'.tr,
              onTap: sampleImage != null && guideId != null
                  ? () => showGuide(
                        imageUrl: sampleImage.identitySampleImage,
                        htmlData: guideId,
                      )
                  : null,
            );
          }).padding(vertical: 8, horizontal: 8),
          const Divider(height: 1, color: GicColors.black4),
          Obx(
            () => DefaultMenuItem(
              titleText: 'profile.identityVerify.scan.selfie'.tr,
              isUploadImage: true,
              imagePath: controller.selfiePhotoPath.value,
              onTap: () => controller.takeSelfie(),
            ),
          ),
          const Divider(height: 1, color: GicColors.black4),
          Obx(() {
            final sampleImage = controller.sampleImage.value;
            final guideSelfie = controller.guideSelfie.value;

            return _btnGuide(
              label: 'profile.identityVerify.scan.guide'.tr,
              onTap: sampleImage != null && guideSelfie != null
                  ? () => showGuide(
                        imageUrl: sampleImage.selfieSampleImage,
                        htmlData: guideSelfie,
                      )
                  : null,
            );
          }).padding(vertical: 8, horizontal: 8),
          const Divider(height: 1, color: GicColors.black4),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _btnGuide({
    required String label,
    VoidCallback? onTap,
  }) {
    return Text(
      label,
      style: GicTextStyle.button2.copyWith(
        decoration: TextDecoration.underline,
        color: onTap != null ? GicColors.orange1 : GicColors.black4,
      ),
    )
        .padding(vertical: 6, horizontal: 8) //
        .ripple(enable: onTap != null)
        .gestures(onTap: onTap);
  }

  Future<void> showGuide({
    required String imageUrl,
    required String htmlData,
  }) async {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                DefaultImageNetwork(
                  imageUrl: imageUrl,
                  height: 200,
                ),
                IconButton(
                  onPressed: () => Get.back(canPop: false),
                  icon: const Icon(Icons.cancel_rounded, color: Colors.white),
                ).paddingAll(0).alignment(Alignment.topRight),
              ],
            ),
            DefaultHtmlWidget(htmlData: htmlData)
                .padding(horizontal: 16, vertical: 16),
          ],
        ),
      ),
    );
  }
}
