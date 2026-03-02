import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/shared/widget/information_dialog.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

import 'bank_details_card.dart';
import 'deposit_step.dart';

class BankTransferAutoSection extends GetView<DepositController> {
  const BankTransferAutoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('deposit.auto.title'.tr, style: GicTextStyle.body2)
            .padding(top: 12, bottom: 10, horizontal: Dimens.horizontalPadding),
        DepositStep(number: 1, instruction: 'deposit.auto.step.1'.tr)
            .padding(horizontal: Dimens.horizontalPadding),
        const BankDetailsCard().padding(vertical: 8),
        DepositStep(number: 2, instruction: 'deposit.auto.step.2'.tr)
            .padding(horizontal: Dimens.horizontalPadding),
        _idDepositSection().padding(vertical: 8),
        DepositStep(number: 3, instruction: 'deposit.auto.step.3'.tr)
            .padding(vertical: 4, horizontal: Dimens.horizontalPadding),
        TextButton(
          onPressed: () async {
            Get.dialog(
              InformationDialog(
                content: Obx(
                  () {
                    if (controller.bankInfo.value == null) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return Html(data: controller.bankInfo.value);
                  },
                ),
              ),
            );
          },
          child: Text('deposit.transfer.btnInformation'.tr),
        )
            .alignment(Alignment.centerRight)
            .padding(horizontal: Dimens.horizontalPadding),
      ],
    );
  }

  Widget _idDepositSection() {
    return Obx(
      () {
        final idDeposit = controller.depositMethodSection.value.bankInfo?.depositId;

        return Row(
          children: [
            Text(
              'ID Deposit:'.tr,
              style: GicTextStyle.h6.copyWith(color: GicColors.black2),
            ).padding(right: 16),
            Text(
              '$idDeposit',
              style: GicTextStyle.h6.copyWith(color: GicColors.black1),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                FlutterClipboard.copy('$idDeposit');
                successSnackbar('dialog.copiedToClipboard'.tr);
              },
              child: Text('btnCopy'.tr),
            ),
          ],
        )
            .padding(left: 32, right: 24, vertical: 2)
            .backgroundColor(GicColors.black5.withOpacity(.2));
      },
    );
  }
}
