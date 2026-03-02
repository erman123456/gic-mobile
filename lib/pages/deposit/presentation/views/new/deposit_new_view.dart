import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/deposit_card.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/deposit_payment.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class DepositNewView extends GetView<DepositController> {
  const DepositNewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Deposit'.tr),
      body: SingleChildScrollView(
        child: [
          Obx(
            () {
              final balance = controller.userBalance.value;
              final idrEstimation = balance?.primadaxIdr.toPriceFormat() ?? '';
              return DepositCard(estimation: idrEstimation);
            },
          ),
          const DepositPayment(),
        ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
      ),
      bottomNavigationBar: Obx(
        () => DefaultSubmitButton(
          label: 'btnSubmit'.tr,
          isLoading: controller.isDepositSending.isTrue,
          onTap: controller.isLoadingConversion.isTrue
              ? null
              : () => controller.sendDepositRequest(),
        ),
      ),
    );
  }
}
