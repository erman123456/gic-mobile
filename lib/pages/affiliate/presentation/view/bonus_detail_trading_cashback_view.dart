import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/domain/entity/detail_trading_cashback_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class BonusDetailTradingCashbackView extends StatelessWidget {
  final RefreshControllerHelper<DetailTradingCashbackItemEntity> refreshHelper;
  final String title;

  const BonusDetailTradingCashbackView({
    required this.refreshHelper,
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: SmartRefresher(
        enablePullUp: true,
        onLoading: () => refreshHelper.loadMore(),
        controller: refreshHelper.refreshCtrl,
        onRefresh: () => refreshHelper.refresh(),
        child: Obx(() {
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
          if (refreshHelper.isFirstLoad.value) {
            return ListView.builder(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: 6,
              itemBuilder: (context, index) {
                return const DefaultShimmer(
                  width: 100,
                  height: 100,
                ).marginOnly(top: 8);
              },
            ).marginAll(16);
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            itemCount: refreshHelper.itemList.length,
            itemBuilder: (context, index) {
              final currItem = refreshHelper.itemList[index];
              final login = currItem.login.toString();
              final symbol = currItem.symbol.toString();
              final payTime = currItem.payTime.toString();
              final closeVolume = currItem.closeVolume.toString();
              final traderComm = currItem.traderComm.toString();
              final nextComm = currItem.netComm.toString();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Container(
                      color: GicColors.deepOrange,
                      child: Row(
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Date'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  'Login'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  'Symbol'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  'Close Volume'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  'Trader Comm'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  'Next Comm'.tr,
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                              ],
                            ).marginOnly(
                                left: 10, right: 70, top: 10, bottom: 10),
                          ),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ': ${'${Jiffy(payTime).yMMMd}  ${Jiffy(payTime).Hms}'}',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  ': $login',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  ': $symbol',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  ': $closeVolume',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  ': $traderComm',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ).marginOnly(bottom: 3),
                                Text(
                                  ': $nextComm',
                                  style: GicTextStyle.body5
                                      .copyWith(color: GicColors.black2),
                                ),
                              ],
                            ).marginOnly(right: 25, top: 10, bottom: 10),
                          ),
                        ],
                      ).marginOnly(left: 20, right: 20),
                    ),
                  ),
                ],
              ).marginOnly(top: 10, left: 16, right: 16);
            },
          );
        }),
      ),
    );
  }
}
