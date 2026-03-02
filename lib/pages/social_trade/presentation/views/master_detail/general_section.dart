import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

class GeneralSection extends GetView<MasterDetailController> {
  const GeneralSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final detailData = controller.detailData.value;

      if (detailData == null) {
        return const CircularProgressIndicator()
            .width(64)
            .height(64)
            .alignment(Alignment.center);
      }

      final general = detailData.general;

      return ListView(
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        children: [
          _generalItem('Balance', general.balance),
          _generalItem('Equity', general.equity),
          _generalItem('Floating PL', general.floatingPl),
          _generalItem('Deposits', general.deposits),
          _generalItem('Withdrawals', general.withdrawals),
          _generalItem('Won', general.won),
          _generalItem('Trades', general.trades),
          _generalItem('Pips', general.pips),
          _generalItem('Expectancy', general.expectancy),
          _generalItem('Monthly', general.monthly),
          _generalItem('Lots', general.lots),
          _generalItem('Trades Per Month', general.tradesPerMonth),
        ],
      );
    });
  }

  Widget _generalItem(String title, String value) {
    return DefaultMenuItem(
      titleText: title,
      trailingText: value,
      showArrow: false,
      trailingTextColor: GicColors.black1,
    );
  }
}
