import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RefreshableSection<T> extends StatelessWidget {
  final RefreshControllerHelper<T> refreshHelper;
  final Widget Function(T curItem) listBuilder;
  const RefreshableSection({
    Key? key,
    required this.refreshHelper,
    required this.listBuilder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
            return listBuilder(currItem);
          },
        );
      }),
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
