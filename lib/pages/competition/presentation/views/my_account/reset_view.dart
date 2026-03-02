import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/reset_equity_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class ResetView extends GetView<ResetEquityController> {
  const ResetView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Reset Equity'.tr),
      body: _buildBody(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              'competition.join.tnc.section1'.tr,
              'competition.join.tnc.section2'.tr,
              'competition.join.tnc.section3'.tr,
            ],
            onTaps: [null, () => controller.onTapShowTerms(), null],
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 8),
          Obx(
            () => DefaultSubmitButton(
              label: 'btnSubmit'.tr,
              isLoading: controller.isLoadingSubmit.value,
              onTap: controller.canSubmit.value
                  ? () => controller.onTapResetEquity()
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Obx(() {
              final userData = controller.userData.value;
              if (userData == null) {
                return const DefaultShimmer(height: 21, width: 152);
              }

              return Text(
                '${userData.competitionTradeAccount.accountType} - ${userData.competitionTradeAccount.accountNumber}',
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              );
            }),
            const Spacer(),
            Text(
              'label.amount'.tr,
              style: GicTextStyle.body5.copyWith(color: GicColors.secondary),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Obx(() => _priceItem(
              item: 'competition.myAcc.equityInitial'.tr,
              value: "${controller.resetInfo.value?.joinEquity} GICT",
              isValueLoading: controller.isLoadingGetAccount.value,
            )).clipRRect(topLeft: 8, topRight: 8),
        Obx(() => _priceItem(
              item: 'competition.myAcc.equityCurrent'.tr,
              value: "${controller.resetInfo.value?.currentEquity} GICT",
              isValueLoading: controller.isLoadingGetAccount.value,
            )).clipRRect(bottomLeft: 8, bottomRight: 8),
        const SizedBox(height: 12),
        Obx(() => _priceItem(
              item: 'competition.myAcc.minFundTransfer'.tr,
              value: "${controller.resetInfo.value?.minimumEquity} GICT",
              isTotal: true,
              isValueLoading: controller.isLoadingGetAccount.value,
            )).clipRRect(all: 8),
        const SizedBox(height: 32),
        Obx(
          () => _accountSelect(
            label: 'exchange.from'.tr,
            value: controller.selectedWalletFrom.value?.name ?? '',
            valueIsLoading: controller.isLoadingGetAccount.value,
            onTap: controller.isLoadingSubmit.value
                ? null
                : () => controller.onChangeWalletFrom(),
          ),
        ),
        const SizedBox(height: 12),
        Obx(
          () => _accountSelect(
            label: 'exchange.to'.tr,
            value: controller.selectedWalletTo.value?.name ?? '',
            valueIsLoading: controller.isLoadingGetAccount.value,
            onTap: null,
          ),
        ),
        const SizedBox(height: 32),
        Obx(
          () => Form(
            key: controller.formKey,
            child: TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              controller: controller.amountCtrl,
              inputFormatters: [CommaTextInputFormatter()],
              validator: (value) {
                if (GetUtils.isLowerThan(
                    double.tryParse(value ?? '0') ?? 0, 0.1)) {
                  return 'Min 0.1';
                }

                return null;
              },
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'legForm.wealthData.depositAmount'.tr,
                isDense: true,
                helperText:
                    '${'fundTransfer.availableBalance'.tr} ${controller.balanceValue} GICT',
                errorText: controller.amountErrMsg.value,
                suffixIcon: TextButton(
                  onPressed: () => controller.onTapMax(),
                  child: Text(
                    'fundTransfer.max'.tr,
                    style: GicTextStyle.body2.copyWith(
                      color: GicColors.orange1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    ).padding(
      horizontal: Dimens.horizontalPadding,
      vertical: Dimens.verticalPadding,
    );
  }

  Widget _priceItem({
    String item = '',
    String value = '0',
    bool isTotal = false,
    bool isValueLoading = false,
  }) {
    return ListTile(
      title: Text(item, style: GicTextStyle.body2),
      trailing: isValueLoading
          ? const DefaultShimmer(height: 21, width: 64)
          : Text(
              value,
              style: GicTextStyle.body2.copyWith(
                color: isTotal ? GicColors.orange1 : null,
              ),
              textAlign: TextAlign.end,
            ),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5);
  }

  Widget _accountSelect({
    required String label,
    required String value,
    bool valueIsLoading = false,
    VoidCallback? onTap,
  }) {
    return Row(
      children: [
        Text(
          label,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).width(42),
        const SizedBox(width: 24),
        valueIsLoading
            ? const DefaultShimmer(width: 120, height: 12)
            : Text(
                value,
                style: GicTextStyle.body4.copyWith(
                  color: onTap != null ? GicColors.orange1 : GicColors.black4,
                ),
              ),
      ],
    )
        .padding(horizontal: 12, vertical: 8)
        .ripple()
        .backgroundColor(GicColors.black5)
        .clipRRect(all: 4)
        .gestures(onTap: onTap);
  }
}
