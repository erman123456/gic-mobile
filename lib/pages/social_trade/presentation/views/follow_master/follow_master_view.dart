import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_master_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/password_field.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class FollowMasterView extends GetView<FollowMasterController> {
  const FollowMasterView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(Dimens.appBarHeight),
        child: DefaultAppBar(title: 'socialTrade.follow.title'.tr),
      ),
      body: SingleChildScrollView(child: _buildBody()),
      bottomNavigationBar: DefaultSubmitButton(
        onTap: () => controller.validateAndGoToBillView(),
        label: 'btnNext'.tr,
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        _masterAccDetail(),
        const Divider(height: 1),
        Obx(
          () => FullScreenSelect<num>(
            isRequired: false,
            titleText: 'gicTrade.manageMaster.selectServer'.tr,
            currentItem: controller.currServer.value,
            items: controller.serverList,
            onChanged: (value) => controller.currServer.value = value,
          ),
        ),
        Obx(
          () => FullScreenSelect<num>(
            isRequired: false,
            isReadOnly: controller.isAccNumberAutoFill.value,
            titleText: 'gicTrade.manageMaster.selectPlatform'.tr,
            currentItem: controller.currPlatform.value,
            items: controller.platformList,
            onChanged: (value) => controller.currPlatform.value = value,
          ),
        ),
        Obx(
          () => Visibility(
            visible: controller.isAccNumberAutoFill.value,
            // child: FullScreenSelect<num>(
            //   isRequired: false,
            //   titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
            //   currentItem: controller.currTradeAcc.value,
            //   items: controller.tradeAccList,
            //   onChanged: (value) => controller.currTradeAcc.value = value,
            // ),
            child: DefaultMenuItem(
              titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
              trailingText:
                  controller.currTradeAcc.value?.accountNumber.toString() ??
                      '-',
              onTap: () => controller.onSelectTradeAccount(),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Form(
              key: controller.accFormKey,
              child: Column(
                children: [
                  Obx(
                    () => DefaultTextFormField(
                      showAsterisk: false,
                      isReadOnly: controller.isAccNumberAutoFill.value,
                      controller: controller.accNumberCtrl,
                      labelText: 'socialTrade.follow.accountNumber'.tr,
                      hintText: '1234567',
                      inputType: TextInputType.number,
                    ),
                  ),
                  PasswordFormField(
                    controller: controller.accPasswordCtrl,
                    labelText: 'label.password'.tr,
                    minLength: 1,
                  ),
                ],
              ),
            ),
            Obx(
              () => RadioGroup(
                label: 'socialTrade.follow.method'.tr,
                isRequired: false,
                children: [
                  DefaultRadio<String>(
                    label: 'Copy',
                    value: 'copy',
                    groupValue: controller.currMethod.value,
                    onChanged: (value) => controller.currMethod.value = value,
                  ),
                  DefaultRadio<String>(
                    label: 'Reverse',
                    value: 'reverse',
                    groupValue: controller.currMethod.value,
                    onChanged: (value) => controller.currMethod.value = value,
                  ),
                ],
              ).alignment(Alignment.centerLeft),
            ).paddingSymmetric(vertical: 8),
          ],
        ).paddingSymmetric(horizontal: Dimens.horizontalPadding),
        const Divider(height: 1),
        Obx(
          () => FullScreenSelect<num>(
            isRequired: false,
            isReadOnly: controller.methodOptionList.isEmpty,
            titleText: 'socialTrade.follow.option'.tr,
            currentItem: controller.currMethodOption.value,
            items: controller.methodOptionList,
            onChanged: (value) => controller.currMethodOption.value = value,
          ),
        ),
        Obx(
          () => _followOptionAdditionalForm(),
        ).paddingSymmetric(horizontal: Dimens.horizontalPadding),
        const SizedBox(height: 16),
        Obx(() => GuideInfoWidget(
              guideInfo: controller.followInfo.value,
            ).padding(horizontal: Dimens.horizontalPadding)),
      ],
    );
  }

  Widget _masterAccDetail() {
    return Obx(() {
      final masterData = controller.masterDetail.value;

      if (masterData == null) {
        return const DefaultShimmer(height: 24, width: 128)
            .alignment(Alignment.centerLeft);
      }

      Widget dataField({
        required String label,
        required String value,
        String? tooltipMessage,
      }) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
            ).padding(vertical: 2),
            const SizedBox(width: 4),
            Text(value, style: GicTextStyle.caption2).padding(vertical: 2),
            Visibility(
              visible: tooltipMessage != null,
              child: DefaultTooltip(
                message: tooltipMessage ?? '',
                child: SvgPicture.asset(
                  Assets.lIconlyDangerCircle,
                  width: 8,
                  height: 8,
                  colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
                ).padding(all: 4).ripple(),
              ),
            ),
          ],
        );
      }

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultImageNetwork(
            imageUrl: masterData.baseData.image,
            width: 34,
            height: 34,
            fit: BoxFit.cover,
          ).clipRRect(all: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                [
                  Text(
                    masterData.baseData.accountName,
                    style: GicTextStyle.caption1
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 4),
                  Visibility(
                    visible: masterData.baseData.isVerified,
                    child: SvgPicture.asset(
                      Assets.blueCheck,
                      width: 12,
                      height: 12,
                    ),
                  ),
                ].toRow(),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 12,
                  children: [
                    dataField(
                      label: 'Server',
                      value: masterData.baseData.serverName,
                    ),
                    dataField(
                      label: 'socialTrade.feeType'.tr,
                      value: masterData.baseData.followFeeType.name,
                      tooltipMessage: masterData.baseData.followFeeType.id == 1
                          ? 'socialTrade.monthlyFee.info'.tr
                          : 'socialTrade.profitSharing.info'.tr,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    })
        .padding(horizontal: 16, vertical: 8)
        .decorated(
          color: GicColors.black5,
          borderRadius: BorderRadius.circular(8),
        )
        .padding(horizontal: 16, vertical: 8);
  }

  Widget _followOptionAdditionalForm() {
    switch (controller.currMethodOption.value.value1) {
      case 2:
        return Form(
          key: controller.optionMultipliedFormKey,
          child: DefaultTextFormField(
            controller: controller.optionMultipliedByMaster,
            inputType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [CommaTextInputFormatter()],
            labelText: 'Multiplied by'.tr,
            validator: (value) {
              if (GetUtils.isLowerThan(
                  double.tryParse(value ?? '0') ?? 0, 0.1)) {
                return 'Min 0.1';
              }

              return null;
            },
          ),
        );
      case 3:
        return Row(
          children: [
            Expanded(
              child: Slider(
                value: controller.optionFixedLot.value,
                onChanged: (val) =>
                    controller.optionFixedLot.value = val.toPrecision(1),
                min: 0.1,
                divisions: 9,
                label: 'Lot Size: ${controller.optionFixedLot.value}',
              ),
            ),
            Text('${controller.optionFixedLot.value} Lot'),
          ],
        );
      case 4:
        return Form(
          key: controller.optionRatioFormKey,
          child: DefaultTextFormField(
            controller: controller.optionRatioLot,
            prefix: const Text('GICT').paddingOnly(right: 12),
            labelText: 'Amount GICT / 0.1 Lots'.tr,
            inputType: const TextInputType.numberWithOptions(decimal: true),
            // inputFormatters: [FormUtils.decimalFormatter],
            inputFormatters: [CommaTextInputFormatter()],
            validator: (value) {
              if (GetUtils.isLowerThan(
                  double.tryParse(value ?? '0') ?? 0, 0.1)) {
                return 'Min 0.1';
              }

              return null;
            },
          ),
        );

      default:
        return const SizedBox();
    }
  }
}
