import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:gic_mobile/shared/widget/fullscreen_select.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:gic_mobile/shared/widget/vertical_divider.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:gic_mobile/pages/crypto_transfer/presentation/controllers/crypto_transfer_controller.dart';

class WithdrawSection extends GetView<CryptoTransferController> {
  const WithdrawSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final appFeatures = controller.featWd.value;
      if (appFeatures == null) {
        return const CircularProgressIndicator().center();
      }

      if (!appFeatures.isActive) {
        return Text(appFeatures.description).center();
      }

      return SingleChildScrollView(child: buildBody());
    });
  }

  Widget buildBody() {
    return Form(
      key: controller.withdrawFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => Text(
              'cryptoTransfer.send.info'.trParams({
                'iso': controller.iso.value,
              }),
              style: GicTextStyle.label,
            ),
          ).padding(bottom: 8, horizontal: Dimens.horizontalPadding),
          Obx(
            () => DefaultTextFormField(
              labelText: 'cryptoTransfer.send.label.address'.trParams({
                'iso': controller.iso.value,
              }),
              hintText: controller.addressExample.value,
              controller: controller.addressSendCtrl,
              showAsterisk: false,
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => controller.onScanQrAddress(),
                    icon: SvgPicture.asset(
                      Assets.lIconlyScan,
                      colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                    ),
                  ),
                  const VerticalDivider(
                    color: GicColors.black3,
                    width: 1,
                  ),
                  Obx(
                    () {
                      if (controller.isLoadingAddress.isTrue) {
                        return const CircularProgressIndicator()
                            .constrained(
                              width: 12,
                              height: 12,
                            )
                            .padding(horizontal: 16);
                      }
                      return IconButton(
                        onPressed: () => controller.onSelectAddress(),
                        icon: SvgPicture.asset(
                          Assets.lIconlyFolder,
                          colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 16),
          DefaultTextFormField(
            labelText: 'Label',
            controller: controller.labelSendCtrl,
            showAsterisk: false,
            validator: (val) {
              if (controller.isSaveAddr.isTrue) {
                return FormUtils.requiredValidation(val);
              }
              return null;
            },
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 16),
          Obx(
            () => FullScreenSelect<int>(
              contentPadding: EdgeInsets.zero,
              isSearchable: false,
              isRequired: false,
              titleText: 'Network'.tr,
              btnSelectText: 'Select Network'.tr,
              currentItem: controller.networkSelected.value,
              items: controller.networkList,
              onChanged: (value) => controller.networkSelected.value = value,
              emptyListTitle: 'No Network',
              emptyListSubtitle: '',
            ),
          ).padding(horizontal: Dimens.horizontalPadding),
          const SizedBox(height: 16),
          Obx(
            () => DefaultTextFormField(
              controller: controller.amountSendCtrl,
              showAsterisk: false,
              labelText: 'cryptoTransfer.send.label.amount'.trParams({
                'iso': controller.iso.value,
              }),
              inputFormatters: [CommaTextInputFormatter()],
              inputType: const TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                final amount = double.tryParse(value ?? '0') ?? 0;
                if (GetUtils.isLowerThan(amount, 0.1)) {
                  return 'Min 0.1';
                }

                final balance = controller.walletBalanceValue.value;
                if (amount > balance) {
                  return 'error.insufficientBalance'.tr;
                }

                return null;
              },
              helperText: '${'cryptoTransfer.send.label.balance'.trParams({
                    'iso': controller.iso.value,
                  })} ${controller.walletBalance} ${controller.iso.value}',
              suffixIcon: TextButton(
                onPressed: () => controller.onTapMax(),
                child: Text(
                  'fundTransfer.max'.tr,
                  style: GicTextStyle.body2.copyWith(color: GicColors.orange1),
                ),
              ),
            ),
          ).padding(horizontal: Dimens.horizontalPadding),
        ],
      ),
    );
  }
}
