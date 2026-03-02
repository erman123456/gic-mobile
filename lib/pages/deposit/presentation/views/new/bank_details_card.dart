import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class BankDetailsCard extends GetView<DepositController> {
  const BankDetailsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextButton(
          onPressed: () {
            FlutterClipboard.copy(
                '${controller.depositMethodSection.value.bankInfo?.bankAccountNumber}');
            successSnackbar('deposit.bankNumberCopied'.tr);
          },
          child: Text('btnCopy'.tr),
        ).alignment(Alignment.topRight).padding(right: 18),
        Obx(
          () {
            final bankInfo = controller.depositMethodSection.value.bankInfo;

            if (bankInfo == null) {
              return const DefaultShimmer(height: 5, width: double.infinity);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                [
                  DefaultImageNetwork(
                    imageUrl: controller.depositMethodSection.value.icon,
                    height: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(bankInfo.bankName),
                ].toRow().padding(bottom: 6),
                _buildDataLabel('${'deposit.transfer.label.bankName'.tr}: ',
                    bankInfo.bankName),
                _buildDataLabel('${'deposit.transfer.label.bankAccount'.tr}: ',
                    bankInfo.bankAccountNumber),
                _buildDataLabel('${'deposit.transfer.label.accountName'.tr}: ',
                    bankInfo.bankAccountName),
              ],
            );
          },
        ).padding(horizontal: 32, vertical: 12),
      ],
    ).backgroundColor(GicColors.black5.withOpacity(.2));
  }

  Widget _buildDataLabel(String label, String data) {
    return Row(
      children: [
        Text(
          label,
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ),
        const SizedBox(width: 4),
        Text(
          data,
          style: GicTextStyle.h6.copyWith(color: GicColors.black1),
        ),
      ],
    ).padding(bottom: 2);
  }
}
