import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/history_gic_trade_section.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/position_view.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/show_dialog.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:flutter_switch/flutter_switch.dart';

import 'delete_account.dart';

class GicTradeDetail extends GetView<GicTradeController> {
  const GicTradeDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: controller.type.value,
        actions: [
          DefaultAppBar.actionButton(
            svgPath: Assets.lIconlyDelete,
            onTap: () => Get.dialog(
              const DeleteAccount(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Obx(() => _buildCard()),
            const Divider(height: 1),
            _buildTabDetail().height(.9.sh),
          ],
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            __cardHead(),
            __cardChild(),
          ],
        )
            .card(
              color: GicColors.black5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            )
            .padding(horizontal: 16),
        Visibility(
          visible: controller.typeIdAccount.value == 2,
          child: __turnOnOff(),
        ),
        __resetPasswordBtn(),
      ],
    );
  }

  Widget __cardHead() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'ID'.tr,
              style: GicTextStyle.caption2.copyWith(color: GicColors.black4),
            ).padding(right: 5),
            Text(
              controller.loginNumber.value,
              style: GicTextStyle.caption2.copyWith(color: GicColors.white),
            ),
          ],
        ).padding(bottom: 8),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profit/Loss (${'label.last7days'.tr})',
                  style:
                      GicTextStyle.caption2.copyWith(color: GicColors.black4),
                ).padding(right: 5),
                Text(
                  '${controller.profit.value} GICT',
                  style: GicTextStyle.h5.copyWith(color: GicColors.white),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'label.profitAllTime'.tr,
                  style:
                      GicTextStyle.caption2.copyWith(color: GicColors.black4),
                ).padding(right: 5),
                Text(
                  '${controller.totalProfit.value} GICT',
                  style: GicTextStyle.h5.copyWith(color: GicColors.white),
                )
              ],
            ),
          ],
        )
      ],
    ).padding(all: 16).backgroundColor(GicColors.blue2).clipRRect(all: 8);
  }

  Widget __cardChild() {
    // final loginNumber = controller.loginNumber.value;
    final margin = controller.margin.value.toString();
    final balance = controller.balance.value.toString();
    final marginFree = controller.marginFree.value.toString();
    final marginLevel = controller.marginLevel.value.toString();
    final leverage = controller.leverage.value;
    return IntrinsicHeight(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _item('Equity'.tr, '${controller.equity.value} GICT'),
              _item('Balance'.tr, balance).padding(top: 7, bottom: 7),
              _item('Leverage'.tr, leverage),
            ],
          ).padding(left: 16, right: 4).expanded(flex: 1),
          const VerticalDivider(
            color: GicColors.black3,
            thickness: 2,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _item('Margin'.tr, margin),
              _item('Free Margin'.tr, marginFree).padding(top: 7, bottom: 7),
              // _item('Level Margin (%)'.tr, marginLevel),
              Text(
                'Level Margin (%)',
                style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
              ),
              Text(
                marginLevel,
                style: GicTextStyle.body5.copyWith(color: GicColors.black2),
              ),
            ],
          ).padding(left: 4, right: 16).expanded(flex: 1),
        ],
      ),
    ).padding(all: 16);
  }

  Widget __turnOnOff() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              controller.mmConnectDescription.isEmpty
                  ? controller.mmConnectStatus.value
                  : controller.mmConnectDescription.value,
              style: GicTextStyle.label.copyWith(color: GicColors.black3),
            ).flexible(),
            Obx(
              () => FlutterSwitch(
                activeColor: GicColors.orange1,
                value: controller.isMmConnect.value,
                activeTextColor: GicColors.white,
                showOnOff: true,
                disabled: controller.isMmConnectDisable.value,
                onToggle: (val) => controller.switchOffOn(val),
              ),
            ),
          ],
        ).padding(left: 16, right: 16),
        Obx(() {
          final labelOnOff = controller.isMmConnect.value
              ? 'gicTrade.descriptionTurnOff'.tr
              : 'gicTrade.descriptionTurnOn'.tr;
          return Text(
            '$labelOnOff *',
            textAlign: TextAlign.left,
            style: GicTextStyle.caption2.copyWith(color: GicColors.red),
          );
        }).alignment(Alignment.topLeft).padding(left: 16, top: 5),
      ],
    );
  }

  Widget __resetPasswordBtn() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: GicColors.orange1),
          fixedSize: const Size(300, 0)),
      onPressed: () => Get.dialog(ShowDialog(
          label1: 'gicTrade.resetPasswordLabel'.tr,
          textColor1: GicColors.black1,
          width: 200,
          height: 190,
          onTap: () => controller.resetPassword())),
      child: Text(
        'auth.forgotPassword.title'.tr,
        style: GicTextStyle.label.copyWith(color: GicColors.orange1),
      ),
    ).padding(vertical: 16);
  }

  Widget _buildTabDetail() {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            labelColor: GicColors.black,
            tabs: [
              Tab(text: 'gictrade.openPosition'.tr),
              Tab(text: 'wallet.historyTitle'.tr),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [PositionView(), const HistoryGicTradeSection()],
        ),
      ),
    );
  }

  Column _item(String text1, String text2) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text1,
          style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
        ).padding(right: 5),
        Text(
          text2,
          style: GicTextStyle.body5.copyWith(color: GicColors.black2),
        ),
      ],
    );
  }
}
