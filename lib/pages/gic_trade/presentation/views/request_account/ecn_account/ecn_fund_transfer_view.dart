import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/ecn_fund_transfer_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class EcnFundTransferView extends GetView<EcnFundTransferController> {
  const EcnFundTransferView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'fundTransfer.bar'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'cryptoTransfer.send'.tr,
          isLoading: controller.isLoadingFundTransfer.value,
          onTap: controller.unlockButton.value
              ? () => controller.onTapStoreFundTransfer()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => _accountSelect(
              label: 'exchange.from'.tr,
              value: controller.selectedWalletFrom.value?.name ?? '',
              valueIsLoading: controller.isLoadingGetAccount.value,
              onTap: controller.isLoadingFundTransfer.value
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
            () {
              final minDepositValue = controller.minDeposit.value;

              if (minDepositValue == null) {
                return const CircularProgressIndicator();
              }

              return Form(
                key: controller.formKey,
                child: DefaultTextFormField(
                  controller: controller.amountCtrl,
                  labelText: 'legForm.wealthData.depositAmount'.tr,
                  helperText:
                      '${'label.minimumDeposit'.tr} $minDepositValue GICT',
                  helperStyle:
                      GicTextStyle.caption2.copyWith(color: GicColors.orange1),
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
                  inputFormatters: [CommaTextInputFormatter()],
                  validator: (value) {
                    if (GetUtils.isLowerThan(
                        double.tryParse(value ?? '0') ?? 0, minDepositValue)) {
                      return '${'label.minimumDeposit'.tr} $minDepositValue';
                    }

                    return null;
                  },
                  inputType:
                      const TextInputType.numberWithOptions(decimal: true),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Obx(
            () => Text(
              '${'fundTransfer.availableBalance'.tr} ${controller.balanceValue} GICT',
            ),
          ),
          const SizedBox(height: 24),
          Obx(() => _appFeatureError(controller.appFeatTfFromPrimadax.value)),
        ],
      ).padding(all: 16),
    );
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
                style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
              ),
      ],
    )
        .padding(horizontal: 12, vertical: 8)
        .ripple(enable: onTap != null)
        .backgroundColor(onTap == null ? Colors.white : GicColors.black5)
        .gestures(onTap: onTap);
  }

  Widget _appFeatureError(AppFeaturesEntity? feature) {
    if (feature == null || feature.isActive) {
      return const SizedBox();
    }

    return Text(
      feature.description,
      textAlign: TextAlign.center,
    ).padding(horizontal: 12, vertical: 4).decorated(
          color: Colors.red[50],
          borderRadius: BorderRadius.circular(4),
        );
  }
}
