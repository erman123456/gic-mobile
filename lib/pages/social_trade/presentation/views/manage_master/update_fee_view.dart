import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_update_fee_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:gic_mobile/shared/widget/tab_button.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class UpdateFeeView extends GetView<MasterUpdateFeeController> {
  const UpdateFeeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.feeType'.tr),
      body: _buildBody().scrollable(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              'gicTrade.agreeTerms1'.tr,
              ' ${'gicTrade.agreeTerms2'.tr} ',
              'gicTrade.agreeTerms1'.tr,
            ],
            onTaps: [null, () => controller.onTapTerm(), null],
          ),
          const SizedBox(height: 16),
          Obx(
            () => DefaultSubmitButton(
              label: 'btnSubmit'.tr,
              isLoading: controller.isLoading.value,
              onTap: controller.canSubmit.value
                  ? () => controller.updateFee()
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isLoadingData.isTrue) {
        return const CircularProgressIndicator().center();
      }

      return Column(
        children: [
          Visibility(
            visible: controller.isAllowProfitShare.isTrue,
            child: Obx(
              () => LayoutGrid(
                columnSizes: [1.fr, 1.fr],
                rowSizes: const [auto],
                columnGap: 8,
                children: [
                  TabButton(
                    label: 'Profit Sharing'.tr,
                    isActive: controller.feeTypeTab.value == 0,
                    onTap: () => controller.feeTypeTab.value = 0,
                  ),
                  TabButton(
                    label: 'socialTrade.monthlyFee'.tr,
                    isActive: controller.feeTypeTab.value == 1,
                    onTap: () => controller.feeTypeTab.value = 1,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Obx(
            () {
              switch (controller.feeTypeTab.value) {
                case 0:
                  return _profitSharingSection();
                case 1:
                  return _inputMonthlyFee();
                default:
                  return const SizedBox();
              }
            },
          ),
          const SizedBox(height: 16),
          Obx(
            () => GuideInfoWidget(
              guideInfo: controller.isAllowProfitShare.isTrue
                  ? controller.createProfitSharingInfo.value
                  : controller.createMonthlyInfo.value,
            ),
          ),
        ],
      );
    }).padding(
      horizontal: Dimens.horizontalPadding,
      vertical: Dimens.verticalPadding,
    );
  }

  Widget _profitSharingSection() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        [
          Text(
            'Profit Sharing'.tr,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          ),
          const SizedBox(width: 4),
          DefaultTooltip(message: 'socialTrade.profitSharing.info'.tr),
        ].toRow(),
        const SizedBox(height: 16),
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              [
                Text('Master'.tr),
                const SizedBox(height: 8),
                Text('${controller.masterShareValue} %')
                    .padding(horizontal: 21, vertical: 8)
                    .backgroundColor(GicColors.black5),
              ].toColumn(),
              Text(':', style: GicTextStyle.h5)
                  .padding(horizontal: 16, bottom: 4),
              [
                Text('Follower'.tr),
                const SizedBox(height: 8),
                Text(
                  '${controller.followerShareValue} %',
                  style: const TextStyle(color: GicColors.black4),
                )
                    .padding(horizontal: 21, vertical: 8)
                    .backgroundColor(GicColors.black5),
              ].toColumn(),
            ],
          ),
        ),
        Obx(
          () => SliderTheme(
            data: SliderThemeData(
              tickMarkShape: SliderTickMarkShape.noTickMark,
            ),
            child: Slider(
              value: controller.masterShareValue.toDouble(),
              onChanged: (val) {
                controller.masterShareValue.value = val.roundToDouble();
                controller.followerShareValue.value = 100 - val.roundToDouble();
              },
              min: 5,
              max: 50,
              divisions: 45,
            ),
          ),
        ),
        [
          Text('5 %', style: GicTextStyle.caption2),
          const Spacer(),
          Text('50 %', style: GicTextStyle.caption2)
        ].toRow().padding(horizontal: 16),
        const SizedBox(height: 16),
        _inputMonthlyFee(),
      ],
    );
  }

  Widget _inputMonthlyFee() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        [
          Text(
            '${'socialTrade.monthlyFee'.tr} (GICT)',
            style: GicTextStyle.label,
          ),
          const SizedBox(width: 4),
          DefaultTooltip(message: 'socialTrade.monthlyFee.info'.tr),
        ].toRow(),
        Form(
          key: controller.formKeyFollowFee,
          child: TextFormField(
            controller: controller.followerCharge,
            onChanged: (_) => controller.validateFeeTypeForm(),
            autovalidateMode: AutovalidateMode.always,
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 4),
              hintText: '-',
            ),
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) {
              if (value == null || value == '') {
                return 'form.required'.tr;
              }

              final amount = double.tryParse(value) ?? 0;
              if (GetUtils.isLowerThan(amount, 10)) {
                return 'Min 10';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
