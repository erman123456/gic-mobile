import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_update_info_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:styled_widget/styled_widget.dart';

class EditMaster extends GetView<MasterUpdateInfoController> {
  const EditMaster({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.manageMaster.editMaster'.tr),
      body: SingleChildScrollView(
        child: _buildBody().marginOnly(top: 16),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnSubmit'.tr,
          isLoading: controller.isLoading.isTrue,
          onTap: controller.canSubmit.value
              ? () => controller.onTapEditMaster()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      verticalDirection: VerticalDirection.down,
      children: [
        Form(
          key: controller.formKey,
          onChanged: () => controller.validateForm(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: '${'form.nicknameLabel'.tr} *',
                  hintText: 'form.nicknameHint'.tr,
                  isDense: true,
                ),
                controller: controller.accountNameEdit,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'form.descriptionLabel'.tr,
                  hintText: 'form.descriptionHint'.tr,
                  isDense: true,
                ),
                controller: controller.bioEdit,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.multiline,
                minLines: 2,
                maxLines: 12,
              ).marginSymmetric(vertical: 24),
              PasswordFormField(
                labelText: 'Investor Password *',
                hint: 'form.passwordHint'.tr,
                controller: controller.accountPasswordEdit,
                minLength: 0,
                validator: (_) => null,
              ),
              const SizedBox(height: 16),
              _buildOption(),
              [
                Text('socialTrade.equityRecommended'.tr,
                    style: GicTextStyle.caption1),
                const Spacer(),
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: controller.recommendationEquity,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ).width(100),
                Text('GICT', style: GicTextStyle.caption1),
              ].toRow().padding(vertical: 10),
              // TextFormField(
              //   validator: (value) => FormUtils.requiredValidation(value),
              //   decoration: InputDecoration(
              //     labelText: 'form.chargeLabel'.tr,
              //     isDense: true,
              //   ),
              //   controller: controller.chargeEdit,
              //   keyboardType: TextInputType.number,
              //   autovalidateMode: AutovalidateMode.onUserInteraction,
              // ),
            ],
          ),
        ).marginOnly(left: 16, right: 16, bottom: 16),
        Obx(
          () => FullScreenSelect(
            isSearchable: true,
            isRequired: true,
            titleText: 'socialTrade.recommendedFollowingOption'.tr,
            btnSelectText: 'btnSelectFollowMethod'.tr,
            currentItem: controller.optionMethodRecommendation.value,
            items: controller.optionMethodRecommendationList,
            onChanged: (value) =>
                controller.optionMethodRecommendation.value = value,
          ),
        ),
        ListTile(
          title: Text(
            'label.profilePhoto'.tr,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black1),
          ),
          onTap: () => controller.changeImageByGallery(),
          trailing: const Icon(Icons.keyboard_arrow_right),
          // isThreeLine: true,
        ),
        const Divider(),
        Obx(
          () {
            final detailData = controller.detailData.value;
            if (detailData == null) {
              return const DefaultShimmer(height: 200).padding(horizontal: 16);
            }
            return detailData.baseData.image != ''
                ? Obx(
                    () => (controller.photoPath.value != '')
                        ? DefaultImageFile(
                            file: File(controller.photoPath.value),
                            width: 200,
                            height: 200,
                          )
                        : DefaultImageNetwork(
                            imageUrl: detailData.baseData.image,
                            width: 200,
                            height: 200,
                          ),
                  ).alignment(Alignment.center)
                : const DefaultImageAsset(
                        asset: Assets.userImg, width: 200, height: 200)
                    .paddingAll(64)
                    .alignment(Alignment.center);
          },
        ).marginOnly(top: 16),
      ],
    );
  }

  Widget _buildOption() {
    return Obx(
      () => RadioGroup(
        label: 'socialTrade.follow.method'.tr,
        isRequired: false,
        children: [
          DefaultRadio<String>(
            label: 'Copy',
            value: 'Copy',
            groupValue: controller.recommendationFollowMethod.value,
            onChanged: (value) =>
                controller.recommendationFollowMethod.value = value,
          ),
          DefaultRadio<String>(
            label: 'Reverse',
            value: 'Reverse',
            groupValue: controller.recommendationFollowMethod.value,
            onChanged: (value) =>
                controller.recommendationFollowMethod.value = value,
          ),
        ],
      ).alignment(Alignment.centerLeft),
    );
  }
}
