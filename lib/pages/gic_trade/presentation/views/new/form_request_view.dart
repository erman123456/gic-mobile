import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_request_controller.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/radio_group.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class FormRequestView extends GetView<GicTradeRequestController> {
  final String title;

  const FormRequestView({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: SingleChildScrollView(
        child: _buildBody().padding(
          horizontal: Dimens.horizontalPadding,
          vertical: Dimens.verticalPadding,
        ),
      ),
      bottomNavigationBar: Obx(() {
        return DefaultSubmitButton(
          label: 'btnCreateAccount'.tr,
          isLoading: controller.isLoadingCreateAccount.value,
          onTap: controller.isTncChecked.value
              ? () => controller.requestTradeAccount()
              : null,
        );
      }),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final data = controller.formData.value;
      if (data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      final description = data.tncDescription.isEmpty
          ? _buildCard(text: data.description)
          : _buildCard(
              child: TncWidget(
                labels: [
                  '${data.description} ',
                  data.tncDescription,
                ],
                onTaps: [
                  null,
                  () => controller.onTapTermShow(
                        title: 'signal.tnc.section2'.tr,
                        filePath: data.tncLink,
                      ),
                ],
              ),
            );

      return Column(
        children: [
          description,
          Obx(
            () => _buildOption(
              label: 'label.metaTraderVersion'.tr,
              value: controller.selectedMetaTrade,
              listOption: data.mt5Option,
            ),
          ),
          _buildCard(
            child: RichText(
              text: TextSpan(
                style: GicTextStyle.label.copyWith(color: GicColors.black2),
                text: '${data.mt5VersionDescription} ',
                children: [
                  TextSpan(
                    text: 'MT5 Android, MT5 iOS.',
                    style: GicTextStyle.body4.copyWith(
                      color: GicColors.orange1,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => Utils.openUrl(
                            Platform.isAndroid
                                ? data.mt5AndroidLink
                                : data.mt5IosLink,
                          ),
                  ),
                ],
              ),
            ),
          ),
          Obx(
            () => _buildOption(
              label: 'label.currency'.tr,
              value: controller.selectedCurrency,
              listOption: data.currencyOption,
            ),
          ),
          _buildCard(text: data.currencyDescription),
          Obx(
            () => _buildOption(
              label: 'Leverage'.tr,
              value: controller.selectedLeverage,
              listOption: data.leverageOption,
            ),
          ),
          _buildCard(text: data.leverageDescription),
          const SizedBox(height: 12),
          _buildCheckBox(openingAccUrl: data.transactionApplicationAccountLink),
        ],
      );
    });
  }

  Widget _buildCard({String? text, Widget? child}) {
    Widget setBg(Widget child) => child
        .padding(
          horizontal: 16,
          vertical: 8,
        )
        .decorated(
          color: GicColors.black5.withOpacity(.4),
          borderRadius: BorderRadius.circular(4),
        );

    if (text != null) {
      return setBg(
        Text(
          text,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
      );
    }

    if (child != null) {
      return setBg(child);
    }

    return const SizedBox();
  }

  Widget _buildOption({
    required String label,
    required Rxn<int> value,
    required List<ItemEntity> listOption,
  }) {
    return RadioGroup(
      label: label,
      children: List.generate(
        listOption.length,
        (index) {
          final currItem = listOption[index];
          return DefaultRadio<int>(
            label: currItem.name,
            value: currItem.id,
            groupValue: value.value,
            onChanged: (v) => value.value = v,
          );
        },
      ).toList(),
    );
  }

  Widget _buildCheckBox({required String openingAccUrl}) {
    return TncWidget(
      labels: [
        'requestTradingAccount.section1'.tr,
        ' ${'requestTradingAccount.section2'.tr} ',
        'requestTradingAccount.section3'.tr,
      ],
      onTaps: [
        null,
        () => controller.onTapTermShow(
              title: 'gicTrade.openingAccountAgreement.title'.tr,
              filePath: openingAccUrl,
            ),
        null
      ],
      isChecked: controller.isTncChecked,
    );
  }
}
