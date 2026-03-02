import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/deposit_card.dart';
import 'package:gic_mobile/pages/withdraw/presentation/controllers/withdraw_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/form_utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_text_form_field.dart';
import 'package:styled_widget/styled_widget.dart';

class WithdrawView extends GetView<WithdrawController> {
  const WithdrawView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'withdraw.title'.trParams({'currencyIso': 'IDR'}),
      ),
      body: Obx(() {
        final appFeatures = controller.appFeatures.value;
        if (appFeatures == null) {
          return const CircularProgressIndicator().center();
        }
        if (!appFeatures.isActive) {
          return Text(appFeatures.description).center();
        }
        return SingleChildScrollView(child: _buildBody());
      }),
      bottomNavigationBar: Obx(() {
        final appFeatures = controller.appFeatures.value;
        if (appFeatures == null) {
          return const CircularProgressIndicator().center();
        }
        return DefaultSubmitButton(
          label: 'btnWithdrawIdr'.tr,
          onTap: appFeatures.isActive ? () => controller.sendRequest() : null,
        );
      }),
    );
  }

  Widget _buildBody() {
    return Form(
      key: controller.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () {
              final balance = controller.userBalance.value;
              final idrEstimation = balance?.primadaxIdr.toPriceFormat() ?? '';
              return DepositCard(estimation: idrEstimation);
            },
          ),
          const Divider(height: 5, color: GicColors.black4),
          DefaultMenuItem(
            titleText: 'label.withdraw'.tr,
            trailingText: controller.userSelectedBank.value?.bank.bankName.toString() ?? 'Select',
            onTap: () => controller.onSelectBankAccount(),
          ),
          [
            Obx(
              () => DefaultTextFormField(
                labelText: 'withdraw.label.amount'.tr,
                inputType: TextInputType.number,
                inputFormatters: [FormUtils.idrCurrencyFormatter],
                validator: (value) {
                  final amount =
                      int.tryParse(GetUtils.numericOnly(value ?? '')) ?? 0;
                  if (amount < 100000) {
                    return 'Min 100,000';
                  }

                  final balance =
                      controller.userBalance.value?.primadaxIdr.toInt() ?? 0;
                  if (amount > balance) {
                    return 'error.insufficientBalance'.tr;
                  }

                  return null;
                },
                showAsterisk: false,
                controller: controller.amountCtrl,
                errorText: controller.amountErr.value,
                onChanged: (_) => controller.amountErr.value = null,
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
            const SizedBox(height: 24),
            Text(
              'withdraw.info.title'.tr,
              style: GicTextStyle.h6,
            ).padding(bottom: 4),
            Obx(
              () {
                if (controller.withdrawInfo.value == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Html(data: controller.withdrawInfo.value);
              },
            ),
          ]
              .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
              .padding(horizontal: Dimens.horizontalPadding),
        ],
      ),
    );
  }
}
