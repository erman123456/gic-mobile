import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/form_master_controller.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:styled_widget/styled_widget.dart';

class FormMaster extends GetView<FormMasterController> {
  const FormMaster({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicTrade.manageMaster.MasterForm'.tr),
      body: SingleChildScrollView(
        child: Obx(() => _buildBody()),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnNext'.tr,
          onTap: controller.canNextPage.value
              ? () => controller.onTapNextPage()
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
        FullScreenSelect<int>(
          isSearchable: true,
          isRequired: false,
          titleText: 'gicTrade.manageMaster.selectServer'.tr,
          btnSelectText: 'gicTrade.manageMaster.selectServer'.tr,
          currentItem: controller.serverSelection.value,
          items: controller.serverSelectionList,
          onChanged: (value) => controller.serverSelection.value = value,
        ),
        Obx(
          () => FullScreenSelect<int>(
            isSearchable: true,
            isRequired: true,
            titleText: 'gicTrade.manageMaster.selectPlatform'.tr,
            btnSelectText: 'gicTrade.manageMaster.selectPlatform'.tr,
            currentItem: controller.platformSelection.value,
            items: controller.platformSelectionList,
            onChanged: (value) => controller.platformSelection.value = value,
            isReadOnly: controller.isMt5Only.isTrue,
          ),
        ),
        Obx(
          () => (controller.isGicAccountLive.value)
              ? DefaultMenuItem(
                  titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
                  trailingText: controller
                          .traderAccountSelection.value?.accountNumber
                          .toString() ??
                      '-',
                  onTap: () => controller.onTapSelectAccountTrade(),
                )
              : Container(),
        ).marginOnly(bottom: 16),
        _buildOption(),
        Obx(() => FullScreenSelect(
              isSearchable: true,
              isRequired: true,
              titleText: 'socialTrade.recommendedFollowingOption'.tr,
              btnSelectText: 'btnSelectFollowMethod'.tr,
              currentItem: controller.optionMethodRecommendation.value,
              items: controller.optionMethodRecommendationList,
              onChanged: (value) =>
                  controller.optionMethodRecommendation.value = value,
            )),
        Form(
          onChanged: () => controller.validateForm(),
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              [
                Text('socialTrade.equityRecommended'.tr,
                    style: GicTextStyle.caption1),
                const Spacer(),
                TextFormField(
                  decoration: const InputDecoration(
                    hintText: '0',
                  ),
                  keyboardType: TextInputType.number,
                  controller: controller.recommendationEquity,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ).width(100),
                Text('GICT', style: GicTextStyle.caption1),
              ].toRow().padding(vertical: 10),
              if (!controller.isGicAccountLive.value)
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: '${'form.accountNumberLabel'.tr} *',
                    hintText: 'form.accountNumberHint'.tr,
                    isDense: true,
                  ),
                  controller: controller.accountNumber,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                ).marginOnly(bottom: 20),
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: '${'form.nicknameLabel'.tr} *',
                  hintText: 'form.nicknameHint'.tr,
                  isDense: true,
                ),
                controller: controller.accountName,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ).marginOnly(bottom: 20),
              PasswordFormField(
                labelText: 'Investor Password *',
                hint: 'form.passwordHint'.tr,
                controller: controller.password,
              ),
              const SizedBox(height: 10),
              TextFormField(
                validator: (value) => FormUtils.requiredValidation(value),
                decoration: InputDecoration(
                  labelText: 'form.descriptionLabel'.tr,
                  hintText: 'form.descriptionHint'.tr,
                  isDense: true,
                ),
                controller: controller.bio,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                minLines: 1,
                maxLines: 4,
              ).marginOnly(bottom: 10),
            ],
          ),
        ).marginOnly(left: 16, right: 16, bottom: 8),
        DefaultMenuItem(
          titleText: 'label.profilePhoto'.tr,
          onTap: () => controller.changeImageByGallery(),
          trailingWidget: SvgPicture.asset(
            Assets.lIconlyArrowRight2,
          ),
        ),
        Obx(
          () => (controller.photoPath.value != '')
              ? DefaultImageFile(
                  file: File(controller.photoPath.value),
                  width: 200,
                  height: 200,
                )
              : Container(),
        ).marginOnly(top: 8, bottom: 16).center(),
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
            value: 'copy',
            groupValue: controller.recommendationFollowMethod.value,
            onChanged: (value) =>
                controller.recommendationFollowMethod.value = value,
          ),
          DefaultRadio<String>(
            label: 'Reverse',
            value: 'reverse',
            groupValue: controller.recommendationFollowMethod.value,
            onChanged: (value) =>
                controller.recommendationFollowMethod.value = value,
          ),
        ],
      ).alignment(Alignment.centerLeft),
    ).paddingSymmetric(horizontal: 16);
  }
}
