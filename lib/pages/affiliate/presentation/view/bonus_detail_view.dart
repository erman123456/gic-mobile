import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_bonus_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class BonusDetailView extends StatelessWidget {
  final RefreshControllerHelper<DetailBonusItemEntity> refreshHelper;
  final String title;

  const BonusDetailView({
    required this.refreshHelper,
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: Column(
        children: [
          _cardHeader(),
          _cardBody(),
        ],
      ),
    );
  }

  Widget _cardHeader() {
    return Container(
      color: GicColors.blue2,
      height: 38,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Batch'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.white),
          ).alignment(Alignment.center).expanded(flex: 1),
          Text(
            'Date (GMT+7)'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.white),
          ).alignment(Alignment.center).expanded(flex: 3),
          Text(
            'Spread Bonus'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.white),
          ).alignment(Alignment.center).expanded(flex: 2),
        ],
      ).padding(horizontal: 16),
    );
  }

  Widget _cardBody() {
    return Expanded(
      child: SmartRefresher(
        enablePullUp: true,
        controller: refreshHelper.refreshCtrl,
        onLoading: () => refreshHelper.loadMore(),
        onRefresh: () =>  refreshHelper.refresh(),
        child: Obx(() {
          if (refreshHelper.isFirstLoad.value) {
            return ListView.builder(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: 30,
              itemBuilder: (context, index) {
                return const DefaultShimmer(
                  width: 20,
                  height: 20,
                ).marginOnly(top: 8);
              },
            );
          }

          if (refreshHelper.isListEmpty) {
            return Center(
              child: PageBlankView(
                title: 'openTrade.nothing.title'.tr,
                subTitle: 'openTrade.nothing.subTitle'.tr,
                imageSvg: Assets.panaIllustInvestmentData,
                width: 200,
                height: 200,
              ),
            );
          }

          return ListView.builder(
            itemCount: refreshHelper.itemList.length,
            itemBuilder: (_, index) {
              final currItem = refreshHelper.itemList[index];
              final batch = currItem.batch.toString();
              final payTime = currItem.payTime.toString();
              final bonus = currItem.bonus.toString();

              return Container(
                height: 30,
                color: (index % 2 == 0) ? GicColors.black5 : GicColors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      batch,
                      style: GicTextStyle.body5.copyWith(
                          color: GicColors.black2),
                      textAlign: TextAlign.center,
                    ).alignment(Alignment.center).expanded(flex: 1),
                    Text(
                      '${Jiffy(payTime).yMMMd}  ${Jiffy(payTime).Hms}',
                      style: GicTextStyle.body5.copyWith(
                          color: GicColors.black2),
                      textAlign: TextAlign.center,
                    ).alignment(Alignment.center).expanded(flex: 3),
                    Text(
                      bonus,
                      style: GicTextStyle.body5.copyWith(
                          color: GicColors.black2),
                      textAlign: TextAlign.right,
                    ).alignment(Alignment.centerRight).expanded(flex: 2),
                  ],
                ).padding(horizontal: 16),
              );
            },
          );
        }),
      ),
    );
  }
}
