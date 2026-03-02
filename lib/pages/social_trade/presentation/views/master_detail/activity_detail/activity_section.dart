import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/open_order_item.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/open_trade_item.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/vertical_divider.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_item.dart';

class ActivitySection extends GetView<MasterDetailController> {
  const ActivitySection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOwner = controller.isUserOwnMaster.value;

      if (isOwner == null) {
        return const DefaultShimmer(height: 32);
      }

      if (isOwner) {
        return _buildFullActivity();
      }

      return _history();
    });
  }

  Widget _buildFullActivity() {
    return Obx(() {
      final index = controller.btnTabIndex.value;
      final openTradeLength = controller.openOrderHelper.itemList.length;
      final openOrderLength = controller.openOrderHelper.itemList.length;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _tabItem(
                isActive: index == 0,
                title: 'wallet.historyTitle'.tr,
                onTap: () => controller.onChangeTabButton(0),
              ).expanded(flex: 1),
              const VerticalDivider(height: 18).padding(horizontal: 4),
              _tabItem(
                title: 'Open Trade ($openTradeLength)',
                isActive: index == 1,
                onTap: () => controller.onChangeTabButton(1),
              ).expanded(flex: 1),
              const VerticalDivider(height: 18).padding(horizontal: 4),
              _tabItem(
                title: 'Open Order ($openOrderLength)',
                isActive: index == 2,
                onTap: () => controller.onChangeTabButton(2),
              ).expanded(flex: 1),
            ],
          ).padding(horizontal: 8),
          const Divider(),
          Expanded(
            child: _buildComponent(),
          ),
        ],
      ).width(100);
    });
  }

  Widget _buildComponent() {
    return IndexedStack(
      index: controller.btnTabIndex.value,
      children: [
        _history(),
        _openTrade(),
        _openOrder(),
      ],
    );
  }

  Widget _tabItem({
    required String title,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: GicTextStyle.body5
          .copyWith(color: isActive ? GicColors.orange1 : GicColors.black3),
    ).padding(vertical: 8).ripple().gestures(onTap: onTap);
  }

  Widget _history() {
    final detailData = controller.detailData.value;
    final refreshHelper = controller.listItemRefresh;
    if (detailData == null) {
      return const DefaultShimmer(height: 64).padding(horizontal: 12);
    } else {
      if (refreshHelper.itemList.isEmpty) {
        return _emptyHistory();
      }
      return SmartRefresher(
        enablePullDown: false,
        enablePullUp: true,
        onLoading: () async => refreshHelper.onRefresh,
        controller: refreshHelper.refreshCtrl,
        child: ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(color: GicColors.black5),
          itemCount: refreshHelper.itemList.length,
          itemBuilder: (_, i) {
            final currItem = refreshHelper.itemList[i];
            return ActivityItem(currItem);
          },
        ),
      );
    }
  }

  Widget _openTrade() {
    final detailData = controller.detailData.value;
    final refreshHelper = controller.openTradeHelper;
    if (detailData == null) {
      return const DefaultShimmer(height: 64).padding(horizontal: 12);
    } else {
      return SmartRefresher(
        key: refreshHelper.globalKey,
        controller: refreshHelper.refreshCtrl,
        enablePullDown: true,
        enablePullUp: true,
        onLoading: () => refreshHelper.loadMore(),
        onRefresh: () => refreshHelper.refresh(),
        child: Obx(() {
          if (refreshHelper.itemList.isEmpty) {
            return _emptyHistory();
          }
          return ListView.separated(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (_, __) => const Divider(),
            itemCount: refreshHelper.itemList.length,
            itemBuilder: (_, i) {
              final currItem = refreshHelper.itemList[i];
              return OpenTradeItem(currItem);
            },
          );
        }),
      );
    }
  }

  Widget _openOrder() {
    final detailData = controller.detailData.value;
    final refreshHelper = controller.openOrderHelper;
    if (detailData == null) {
      return const DefaultShimmer(height: 64).padding(horizontal: 12);
    } else {
      return SmartRefresher(
        key: refreshHelper.globalKey,
        controller: refreshHelper.refreshCtrl,
        enablePullDown: false,
        enablePullUp: true,
        onLoading: () => refreshHelper.loadMore(),
        onRefresh: () => refreshHelper.refresh(),
        child: Obx(() {
          if (refreshHelper.itemList.isEmpty) {
            return _emptyHistory();
          }
          return ListView.separated(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (_, __) => const Divider(),
            itemCount: refreshHelper.itemList.length,
            itemBuilder: (_, i) {
              final currItem = refreshHelper.itemList[i];
              return OpenOrderItem(currItem);
            },
          );
        }),
      );
    }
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
