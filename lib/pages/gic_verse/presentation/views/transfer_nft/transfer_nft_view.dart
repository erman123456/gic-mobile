import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/transfer_nft_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

import 'receive_section.dart';
import 'send_section.dart';

class TransferNftView extends GetView<TransferNftController> {
  const TransferNftView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Transfer NFT'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(() {
        if (controller.tabIndex.value == 1) {
          return const SizedBox();
        }

        return DefaultSubmitButton(
          onTap: controller.gasFee.value == null
              ? null
              : () => controller.sendNft(),
          label: 'btnSend'.tr,
        );
      }),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Obx(
          () {
            final label = controller.tabIndex.value == 0
                ? 'gicVerse.transferNft.send.title'
                : 'gicVerse.transferNft.receive.title';
            return Text(
              label.tr,
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            );
          },
        ),
        _buildMethod().padding(top: 8, bottom: 12),
        Expanded(
          child: Obx(
            () => IndexedStack(
              index: controller.tabIndex.value,
              children: const [
                SendSection(),
                ReceiveSection(),
              ],
            ),
          ),
        ),
      ],
    ).padding(
      horizontal: Dimens.horizontalPadding,
      vertical: Dimens.verticalPadding,
    );
  }

  Widget _buildMethod() {
    return Obx(
      () {
        final currIndex = controller.tabIndex.value;
        return LayoutGrid(
          rowSizes: const [auto],
          columnSizes: const [auto, auto],
          columnGap: 8,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: currIndex == 0 ? GicColors.orange1 : GicColors.black5,
                textStyle: GicTextStyle.label,
              ),
              onPressed: () => controller.changePage(0),
              child: Text(
                // 'cryptoTransfer.send'.tr,
                'btnWithdraw'.tr,
                style: TextStyle(
                  color: currIndex == 0 ? GicColors.white : GicColors.black1,
                ),
              ),
            ).width(double.infinity),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: currIndex == 1 ? GicColors.orange1 : GicColors.black5,
                textStyle: GicTextStyle.label,
              ),
              onPressed: () => controller.changePage(1),
              child: Text(
                // 'cryptoTransfer.receive'.tr,
                'btnDeposit'.tr,
                style: TextStyle(
                  color: currIndex == 1 ? GicColors.white : GicColors.black1,
                ),
              ),
            ).width(double.infinity),
          ],
        );
      },
    );
  }
}
