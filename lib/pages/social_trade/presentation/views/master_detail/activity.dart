import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_order_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/open_trade_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/history_section.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/open_order_item.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/open_trade_item.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/activity_detail/refreshable_section.dart';
import 'package:styled_widget/styled_widget.dart';

class Activity extends GetView<MasterDetailController> {
  const Activity({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isOwner = controller.isUserOwnMaster.value;
      if (controller.authToken.isAuthenticated.value || isOwner == true) {
        return _isOwner().height(.85.sh);
      }
      return const HistorySection();
    });
  }

  Widget _isOwner() {
    final openTradeLength = controller.openTradeHelper.itemList.length;
    final openOrderLength = controller.openOrderHelper.itemList.length;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: TabBar(
            tabs: [
              Tab(text: 'wallet.historyTitle'.tr),
              Tab(text: '${'Open Trade'.tr} ($openTradeLength)'),
              Tab(text: '${'Open Order'.tr} ($openOrderLength)'),
            ],
          ),
        ),
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const HistorySection(),
            RefreshableSection<OpenTradeItemEntity>(
              refreshHelper: controller.openTradeHelper,
              listBuilder: (curItem) {
                return OpenTradeItem(curItem);
              },
            ),
            RefreshableSection<OpenOrderItemEntity>(
              refreshHelper: controller.openOrderHelper,
              listBuilder: (curItem) {
                return OpenOrderItem(curItem);
              },
            ),
          ],
        ),
      ),
    );
  }
}
