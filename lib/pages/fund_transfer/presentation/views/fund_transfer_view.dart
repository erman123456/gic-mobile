import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/controllers/fund_transfer_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class FundTransferView extends GetView<FundTransferController> {
  const FundTransferView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'fundTransfer.bar'.tr),
      body: Obx(() {
        final appFeatures = controller.appFeatTfToPrimadax.value;
        if (appFeatures == null) {
          return const CircularProgressIndicator().center();
        }
        // if (!appFeatures.isActive) {
        //   return Text(appFeatures.description).center();
        // }
        return _buildBody();
      }),
      bottomNavigationBar: Obx(
        () {
          final appFeatures = controller.appFeatTfToPrimadax.value;
          if (appFeatures == null) {
            return const CircularProgressIndicator().center();
          }
          return DefaultSubmitButton(
            label: 'cryptoTransfer.send'.tr,
            isLoading: controller.isLoadingFundTransfer.value,
            onTap: controller.unlockButton.isTrue
                ? () => controller.onTapStoreFundTransfer()
                : null,
          );
        },
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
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
              onTap: controller.isLoadingFundTransfer.value
                  ? null
                  : () => controller.onChangeWalletTo(),
            ),
          ),
          const SizedBox(height: 32),
          Obx(
            () => Form(
                key: controller.formKey,
                child: DefaultTextFormField(
                  inputFormatters: [CommaTextInputFormatter()],
                  inputType:
                      const TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    final amount = double.tryParse(value ?? '0') ?? 0;
                    if (GetUtils.isLowerThan(amount, 0.1)) {
                      return 'Min 0.1';
                    }

                    final balance = controller.balanceValue.value;
                    if (amount > balance) {
                      return 'error.insufficientBalance'.tr;
                    }
                    return null;
                  },
                  controller: controller.amountCtrl,
                  labelText: 'legForm.wealthData.depositAmount'.tr,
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
                )),
          ),
          const SizedBox(height: 24),
          Obx(() => _appFeatureError(controller.appFeatTfToPrimadax.value)),
          const SizedBox(height: 8),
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
        .ripple()
        .backgroundColor(GicColors.black5)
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
