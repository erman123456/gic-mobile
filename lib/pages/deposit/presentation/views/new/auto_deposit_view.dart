import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/bank_transfer_auto_section.dart';
import 'package:gic_mobile/pages/deposit/presentation/views/new/deposit_card.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class AutoDepositView extends GetView<DepositController> {
  const AutoDepositView({Key? key}) : super(key: key);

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
          const BankTransferAutoSection(),
        ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
      ),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'btnRedirect'.trParams({'route': 'label.wallet'.tr}),
        onTap: () => Utils.getBackToMain(thenToWallet: true),
      ),
    );
  }
}
