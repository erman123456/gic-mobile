import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/execute_signal_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_decimal_form_field.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:gic_mobile/shared/widget/default_menu_item.dart';

class ExecuteSignalView extends GetView<ExecuteSignalController> {
  const ExecuteSignalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'signal.executeSignal'.tr),
      body: _buildBody(),
      bottomNavigationBar: DefaultSubmitButton(
        isLoading: controller.isLoadingSubmit.value,
        label: 'signal.executeSignal'.tr,
        onTap: () => controller.btnExecuteSignal(),
      ),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final data = controller.detailPost.value;

      if (controller.isLoading.value || data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _headBody(
              signalTitle: data.signalTitle,
              signalType: data.signalType.name,
              signalPair: data.signalPair.name,
              signalImageThumbnail: data.signalImageThumbnail,
            ).padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding,
            ),
            Obx(
              () => DefaultMenuItem(
                titleText: 'gicTrade.manageMaster.selectTraderAccount'.tr,
                trailingText: controller.traderAccountSelected.value?.accountNumber.toString() ?? '-',
                onTap: () => controller.onTapSelectAccountTrade(),
              ),
            ),
            _formExecute(data).padding(
              horizontal: Dimens.horizontalPadding,
              vertical: Dimens.verticalPadding,
            ),
          ],
        ),
      );
    });
  }

  Widget _headBody({
    required String signalTitle,
    required String signalType,
    required String signalPair,
    required String signalImageThumbnail,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: Text(
            signalTitle,
            style: GicTextStyle.h5,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            sellBuy(signalType),
            const SizedBox(width: 8),
            Text(
              signalPair,
              style: GicTextStyle.body5.copyWith(
                color: GicColors.blue2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _formExecute(PostEntityItem data) {
    return Form(
      // onChanged: () => controller.validateForm(),
      key: controller.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultDecimalFormField(
            controller: controller.openPositionCtrl,
            labelText: 'form.createSignal.openPrice'.tr,
            minValue: 0.1,
          ),
          DefaultDecimalFormField(
            controller: controller.takeProfitCtrl,
            labelText: 'form.createSignal.takeProfit'.tr,
            minValue: 0.1,
          ),
          DefaultDecimalFormField(
            controller: controller.stopLossCtrl,
            labelText: 'form.createSignal.slPrice'.tr,
            minValue: 0.1,
          ),
          DefaultDecimalFormField(
            controller: controller.volumeCtrl,
            labelText: 'label.volume'.tr,
            minValue: 0.01,
          ),
        ],
      ),
    );
  }

  Widget sellBuy(String label) {
    final isSell = label.toLowerCase() == 'sell';

    final bgColor = isSell ? GicColors.red : GicColors.green;

    return Text(
      GetUtils.capitalizeFirst(label) ?? '',
      style: GicTextStyle.label.copyWith(color: Colors.white),
    )
        .padding(horizontal: 18, vertical: 2)
        .decorated(color: bgColor, borderRadius: BorderRadius.circular(24));
  }
}
