import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/views/detail/position_item.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class PositionView extends GetView<GicTradeController> {
  PositionView({Key? key}) : super(key: key);

  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () async => controller.loadOpenTradeList(),
      onRefresh: () async => controller.refreshOpenTrade(),
      controller: controller.openTradeRefreshCtrl,
      child: Obx(() {
        if (controller.isShimmer.value) {
          return const DefaultShimmer(height: 64).padding(horizontal: 12);
        }

        if (controller.openTrade.isEmpty &&
            !controller.openTradeRefreshCtrl.isLoading &&
            !controller.openTradeRefreshCtrl.isRefresh) {
          return PageBlankView(
            title: 'openTrade.nothing.title'.tr,
            subTitle: 'openTrade.nothing.subTitle'.tr,
            imageSvg: Assets.panaIllustInvestmentData,
            width: 200,
            height: 200,
          ).center().height(.7.sh);
        }

        return ListView.separated(
          separatorBuilder: (_, __) => const Divider(),
          itemCount: controller.openTrade.length,
          itemBuilder: (_, i) {
            final currItem = controller.openTrade[i];
            return PositionItem(currItem);
          },
        );
      }),
    );
  }
}
