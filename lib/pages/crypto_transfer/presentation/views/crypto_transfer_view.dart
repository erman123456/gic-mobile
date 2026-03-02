import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/pages/crypto_transfer/presentation/controllers/crypto_transfer_controller.dart';

import 'deposit_section.dart';
import 'withdraw_section.dart';

class CryptoTransferView extends GetView<CryptoTransferController> {
  const CryptoTransferView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        titleWidget: Obx(
          () => Text(
            controller.appBarTitle.value,
            style: GicTextStyle.caption1,
          ),
        ),
      ),
      body: _buildBody(),
      bottomNavigationBar: Obx(() => controller.bottomNavWidget.value)
          .border(top: 1, color: GicColors.black4),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: Dimens.verticalPadding),
        Obx(
          () => DefaultImageNetwork(
            imageUrl: controller.currencyIcon.value,
            width: 48,
            height: 48,
          ),
        ),
        const SizedBox(height: 8),
        Text('Balance', style: GicTextStyle.body3),
        const SizedBox(height: 4),
        Obx(
          () => Text(
            '${controller.walletBalance} ${controller.iso.value}',
            style: GicTextStyle.body3,
          ),
        ),
        const SizedBox(height: 8),
        Obx(
          () => Text(
            'cryptoTransfer.info'.trParams({'iso': controller.iso.value}),
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          ),
        ).padding(horizontal: Dimens.horizontalPadding),
        // _buildMethod()
        //     .padding(top: 8, bottom: 12, horizontal: Dimens.horizontalPadding),
        const SizedBox(height: 8),
        DefaultTabController(
          length: 2,
          initialIndex: controller.tabIndex.value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TabBar(
                onTap: controller.changePage,
                tabs: [
                  Tab(child: Text('btnWithdraw'.tr, style: GicTextStyle.body5)),
                  Tab(child: Text('btnDeposit'.tr, style: GicTextStyle.body5)),
                ],
              ),
              const SizedBox(height: 8),
              TabBarView(
                physics: const ClampingScrollPhysics(),
                children: [
                  const WithdrawSection(),
                  const DepositSection().padding(
                    horizontal: Dimens.horizontalPadding,
                    vertical: Dimens.verticalPadding,
                  ),
                ],
              ).flexible(),
            ],
          ),
        ).flexible(),

        // Expanded(
        //   child: Obx(
        //     () => IndexedStack(
        //       index: controller.tabIndex.value,
        //       children: [
        //
        //       ],
        //     ),
        //   ),
        // ),
      ],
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
                backgroundColor:
                    currIndex == 0 ? GicColors.orange1 : GicColors.black5,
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
                backgroundColor:
                    currIndex == 1 ? GicColors.orange1 : GicColors.black5,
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
