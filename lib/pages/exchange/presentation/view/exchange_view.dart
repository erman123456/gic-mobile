import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/exchange/presentation/controllers/exchange_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class ExchangeView extends GetView<ExchangeController> {
  const ExchangeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'exchange.title'.tr,
        actions: [
          Visibility(
            visible: false,
            child: DefaultAppBar.actionButton(
              svgPath: Assets.lIconlyFilter,
              onTap: () => controller.showFilter(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(child: _buildBody()),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'exchange.title'.tr,
          isLoading: controller.isLoading.value,
          onTap: controller.unlockButton.value
              ? () => controller.onSubmit()
              : null,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Obx(
          () => _amountValue(
            label: 'exchange.from'.tr,
            balance: controller.balanceValue.value.toDouble(),
            value:
                'Saldo ${controller.balanceValue.value.toDouble().toPriceFormat()}',
            formKey: controller.fromAmountKey,
            controller: controller.fromAmountCtrl,
            inputTextLabel: 'label.quantity'.tr,
            isoLabel: controller.fromIsoSelected.value.value1,
            onIsoTap: () => controller.onFromIsoChange(),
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
        SvgPicture.asset(
          Assets.lIconlyArrowDown,
          colorFilter: const ColorFilter.mode(GicColors.white, BlendMode.srcIn),
          width: 18,
          height: 18,
        )
            .paddingAll(4)
            .backgroundColor(GicColors.orange1)
            .clipOval()
            .padding(vertical: 16),
        Obx(
          () => _amountValue(
            isInputEnabled: false,
            isAutoFocused: false,
            label: 'exchange.to'.tr,
            value: 'exchange.exchangeAmount'.tr,
            formKey: controller.toAmountKey,
            controller: controller.toAmountCtrl,
            inputTextLabel: 'exchange.exchangeAmount'.tr,
            isoLabel: controller.toIsoSelected.value.value1,
            onIsoTap: () => controller.onToIsoChange(),
          ),
        ),
        Visibility(
          visible: false,
          child: Row(
            children: [
              Text(
                'form.exchange.slippageToleranceLabel'.tr,
                style: GicTextStyle.body4,
              ),
              const Spacer(),
              Obx(
                () => Text(
                  '${controller.slippageValue.value} %',
                  style: GicTextStyle.body4.copyWith(color: GicColors.orange1),
                ).padding(horizontal: 4, vertical: 2).ripple().gestures(
                      onTap: () => controller.showFilter(),
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 42),
        _buildNote(),
        const SizedBox(height: 24),
        Visibility(
          visible: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Powered by:'.tr,
                style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
              ),
              const SizedBox(height: 8),
              SvgPicture.asset(
                Assets.primadax,
                alignment: Alignment.center,
                height: 32,
                colorFilter: const ColorFilter.mode(GicColors.productPrimadax, BlendMode.srcIn),
              ),
            ],
          ).padding(vertical: 4),
        ),
      ],
    ).padding(
      horizontal: 16,
      vertical: 18,
    );
  }

  Widget _buildNote() {
    return Obx(() {
      final info = controller.guideInfo.value;
      if (info == null) {
        return const CircularProgressIndicator();
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'exchange.note'.tr,
            textAlign: TextAlign.left,
            style: GicTextStyle.h6.copyWith(color: GicColors.black1),
          ),
          DefaultHtmlWidget(htmlData: info),
          // const SizedBox(height: 4),
          // Text(
          //   '1. ${'exchange.note1'.tr}',
          //   style: GicTextStyle.body5.copyWith(color: GicColors.black1),
          // ),
          // RichText(
          //   textAlign: TextAlign.left,
          //   text: TextSpan(
          //     text: '2. ${'exchange.note2'.tr}',
          //     style: GicTextStyle.body5.copyWith(color: GicColors.black1),
          //     children: [
          //       TextSpan(
          //         text: ' ${'exchange.note3'.tr}.',
          //         style: const TextStyle(color: GicColors.orange1),
          //         recognizer: TapGestureRecognizer()
          //           ..onTap = () => Utils.openUrl(controller.primadaxUrl.value),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      );
    });
  }

  Widget _amountValue({
    required String label,
    double balance = 0.0,
    required String value,
    required GlobalKey<FormState> formKey,
    required TextEditingController controller,
    required String inputTextLabel,
    required String isoLabel,
    required VoidCallback? onIsoTap,
    bool isInputEnabled = true,
    bool isAutoFocused = true,
    Widget? suffixIcon,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              label,
              style: GicTextStyle.body2.copyWith(color: GicColors.black2),
            ),
            const Spacer(),
            Text(
              value,
              style: GicTextStyle.h6.copyWith(color: GicColors.black2),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Form(
                key: formKey,
                child: TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  enabled: isInputEnabled,
                  autofocus: isAutoFocused,
                  controller: controller,
                  inputFormatters: [CommaTextInputFormatter()],
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    final amount = double.tryParse(value ?? '0') ?? 0;
                    if (GetUtils.isLowerThan(
                        double.tryParse(value ?? '0') ?? 0, 0.1)) {
                      return 'Min 0.1';
                    }
                    if (amount > balance) {
                      return 'error.insufficientBalance'.tr;
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: inputTextLabel,
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    hintStyle:
                        GicTextStyle.body2.copyWith(color: GicColors.black3),
                    suffixIcon: suffixIcon,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  isoLabel,
                  style: GicTextStyle.body2.copyWith(color: GicColors.orange1),
                ),
                SvgPicture.asset(
                  Assets.lIconlyArrowRight2,
                  colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                  width: 21,
                  height: 21,
                ),
              ],
            )
                .alignment(Alignment.centerRight)
                .padding(left: 4, vertical: 4)
                .ripple()
                .gestures(onTap: onIsoTap),
          ],
        ),
      ],
    )
        .padding(horizontal: 8, top: 12, bottom: 4)
        .backgroundColor(GicColors.black5);
  }
}
