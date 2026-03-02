import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/history_gic_trade_item.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryGicTradeSection extends GetView<GicTradeController> {
  const HistoryGicTradeSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final optionDateFilter = controller.optionDateFilter;
    return [
      [
        Text(
          'socialTrade.activity'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
        ),
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyCalendar,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {},
          itemBuilder: (_) => List.generate(optionDateFilter.length, (index) {
            final currItem = optionDateFilter[index];
            return PopupMenuItem(
              enabled: false,
              value: currItem.id,
              child: [
                DefaultImageNetwork(
                  imageUrl: currItem.icon,
                  width: 15,
                  height: 15,
                ),
                const SizedBox(width: 5),
                Text(
                  currItem.name,
                  style: GicTextStyle.caption1.copyWith(
                    color: GicColors.black2,
                  ),
                ),
                const Spacer(),
                Visibility(
                  visible: controller.dateFilterSelected.value == currItem.id,
                  child: SvgPicture.asset(
                    Assets.check,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                  ),
                ),
              ].toRow().ripple().gestures(
                    onTap: () => controller.dateFilterSwitcher(currItem.id),
                  ),
            );
          }),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(horizontal: 16),
      const SizedBox(height: 10),
      Obx(
        () => _card().padding(horizontal: 16),
      ),
      const SizedBox(height: 20),
      _historyList().height(.5.sh)
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget _historyList() {
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => controller.loadHistoryTradeList(),
      onRefresh: () => controller.refreshHistoryList(),
      controller: controller.historyGicTradeRefreshCtrl,
      child: Obx(() {
        if (controller.historyTrade.isEmpty &&
            !controller.historyGicTradeRefreshCtrl.isLoading) {
          return _emptyHistory();
        }
        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(color: GicColors.black5),
          itemCount: controller.historyTrade.length,
          itemBuilder: (_, i) {
            final currItem = controller.historyTrade[i];
            return HistoryGicTradeItem(currItem);
          },
        );
      }),
    );
  }

  Widget _card() {
    final activityItem = controller.activityItem.value;
    if (activityItem == null || controller.activityShimmer.value) {
      return const DefaultShimmer(width: double.infinity, height: 100);
    }
    return [
      cell(
        label: 'socialTrade.followingList.profit'.tr,
        value: activityItem.profit,
      ),
      cell(
        label: 'btnDeposit'.tr,
        value: activityItem.deposit,
      ).backgroundColor(GicColors.black5),
      cell(
        label: 'swap'.tr,
        value: activityItem.swap,
      ),
      cell(
        label: 'label.commission'.tr,
        value: activityItem.commission,
      )
    ].toColumn();
  }

  Widget cell({required String label, required num value}) {
    return [
      Text(label, style: GicTextStyle.label),
      Text(
        value.toPriceFormat(),
        style: GicTextStyle.label.copyWith(
            color: value.isNegative ? GicColors.red : GicColors.green),
      ),
    ]
        .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
        .padding(all: 10)
        .border(bottom: 0.2);
  }

  PopupMenuItem popUpMenuItem(
      {required int value, required String label, required String svgIcon}) {
    return PopupMenuItem(
      value: value,
      child: [
        SvgPicture.asset(svgIcon, width: 15, height: 15),
        const SizedBox(width: 5),
        Text(
          label,
          style: GicTextStyle.caption1.copyWith(
            color: GicColors.black2,
          ),
        ),
      ].toRow(),
    );
  }

  Widget _emptyHistory() {
    return Center(
      child: PageBlankView(
        title: 'openTrade.nothing.title'.tr,
        subTitle: 'openTrade.nothing.subTitle'.tr,
        imageSvg: Assets.panaIllustInvestmentData,
        width: 200,
        height: 200,
      ),
    ).marginOnly(bottom: 16);
  }
}
