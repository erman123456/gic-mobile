import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_downline_history_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/history_gic_trade_item.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart' hide RefreshIndicator;
import 'package:styled_widget/styled_widget.dart';

class AffiliateDownlineHistoryView
    extends GetView<AffiliateDownlineHistoryController> {
  const AffiliateDownlineHistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'affiliate.tradingHistory'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final historyRefresh = controller.historyRefresh;

    return Column(
      children: [
        _buildHeaderInfo().padding(horizontal: 16, vertical: 16),
        Text('wallet.historyTitle'.tr, style: GicTextStyle.body5)
            .padding(horizontal: 16, vertical: 8)
            .alignment(Alignment.centerLeft),
        SmartRefresher(
          key: historyRefresh.globalKey,
          enablePullDown: true,
          enablePullUp: true,
          onLoading: () => historyRefresh.loadMore(),
          onRefresh: () => historyRefresh.refresh(),
          controller: historyRefresh.refreshCtrl,
          child: Obx(() {
            if (historyRefresh.itemList.isEmpty &&
                !historyRefresh.refreshCtrl.isLoading &&
                !historyRefresh.refreshCtrl.isRefresh) {
              return PageBlankView(
                title: 'openTrade.nothing.title'.tr,
                subTitle: 'openTrade.nothing.subTitle'.tr,
                imageSvg: Assets.panaIllustInvestmentData,
                width: 200,
                height: 200,
              ).center();
            }

            return ListView.separated(
              separatorBuilder: (_, __) => const Divider(),
              itemCount: historyRefresh.itemList.length,
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (_, i) {
                final curr = historyRefresh.itemList[i];
                return HistoryGicTradeItem(curr);
              },
            );
          }),
        ).expanded(),
      ],
    );
  }

  Widget _buildHeaderInfo() {
    return Obx(() {
      if (controller.downlineEmail.value == null) {
        return const DefaultShimmer(height: 64);
      }

      final textStyle = GicTextStyle.h6.copyWith(color: GicColors.black5);
      return LayoutGrid(
        rowSizes: [21.px],
        columnSizes: const [auto, auto],
        children: [
          Text('label.email'.tr, style: textStyle),
          Text(controller.downlineEmail.value!, style: textStyle)
              .alignment(Alignment.centerRight),
          // Text(
          //   'Total Bonus Level ${controller.downlineLevel.value!}',
          //   style: textStyle,
          // ),
          // Text('${controller.downlineBonus.value!} GICT', style: textStyle)
          //     .alignment(Alignment.centerRight),
        ],
      );
    }).padding(horizontal: 16, vertical: 12).decorated(
          color: GicColors.blue1,
          borderRadius: BorderRadius.circular(Dimens.borderRadius),
        );
  }
}
