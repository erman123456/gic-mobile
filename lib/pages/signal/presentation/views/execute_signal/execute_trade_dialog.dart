import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/sell_buy_widget.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/execute_signal_controller.dart';

class ExecuteTradeDialog extends GetView<ExecuteSignalController> {
  const ExecuteTradeDialog({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _content().padding(horizontal: 16, vertical: 8),
          const Divider(height: 1, thickness: 1),
          const SizedBox(height: 8),
          Obx(
            () => DefaultButton(
              label: 'signal.execute.yes'.tr,
              isDisabled: controller.isLoadingSubmit.isTrue,
              onPressed: () => controller.executeSignal(),
            ),
          ).width(double.infinity).padding(horizontal: 16),
          DefaultButton(
            isActive: false,
            label: 'signal.execute.no'.tr,
            onPressed: () => Get.back(),
          ).width(double.infinity).padding(horizontal: 16),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _content() {
    final data = controller.detailPost.value;

    if (controller.isLoading.value || data == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'signal.executeConfirmation'.tr,
          style: GicTextStyle.h5,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SellBuyWidget(id: data.signalType.id, name: data.signalType.name),
            const SizedBox(width: 8),
            Text(
              data.signalPair.name,
              style: GicTextStyle.body5.copyWith(
                color: GicColors.blue2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const VerticalDivider(
              width: 16,
              thickness: 1,
              color: GicColors.black4,
            ).height(18),
            Text(
              'signal.executedCount'.trParams({
                'count': data.totalExecuted.toString(),
              }),
              style: GicTextStyle.body5.copyWith(color: GicColors.blue2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _signalTriggerValue(
          openPrice: controller.openPositionCtrl.text,
          stopLoss: controller.stopLossCtrl.text,
          takeProfit: controller.takeProfitCtrl.text,
        ),
        const SizedBox(height: 8),
        Text('label.volume'.tr,
                style: GicTextStyle.caption2.copyWith(color: GicColors.black1))
            .center(),
        const SizedBox(height: 4),
        Text(controller.volumeCtrl.text,
                style: GicTextStyle.body2.copyWith(color: GicColors.black1))
            .center(),
      ],
    );
  }

  Widget _signalTriggerValue({
    required String openPrice,
    required String takeProfit,
    required String stopLoss,
  }) {
    final labelTextStyle =
        GicTextStyle.caption2.copyWith(color: GicColors.black1);
    final valueTextStyle = GicTextStyle.body2.copyWith(color: GicColors.black1);

    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr],
      rowSizes: [12.px, 24.px],
      children: [
        Text('form.createSignal.openPrice'.tr, style: labelTextStyle).center(),
        Text('form.createSignal.takeProfit'.tr, style: labelTextStyle).center(),
        Text('form.createSignal.stopLoss'.tr, style: labelTextStyle).center(),
        Text(openPrice, style: valueTextStyle).center(),
        Text(takeProfit, style: valueTextStyle).center(),
        Text(stopLoss, style: valueTextStyle).center(),
      ],
    );
  }
}
