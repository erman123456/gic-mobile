import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class HistorySection extends GetView<MyNftDetailController> {
  const HistorySection({Key? key}) : super(key: key);

  static final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.historyListHelper;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isListEmpty) {
          return PageBlankView(
            title: 'openTrade.nothing.title'.tr,
            // subTitle: 'gicVerse.myNftDetail.emptyTrade.subTitle'.tr,
            subTitle: '',
            imageSvg: Assets.panaIllustInvestmentData,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          separatorBuilder: (_, __) => const Divider(height: 16, thickness: 2),
          // sesuai kebutuhan
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];

            return _historyList(item: currItem);
          },
        );
      }),
    );
  }

  Widget _historyList({required GicTradeHistoryItemEntity item}) {
    return ExpansionTile(
      initiallyExpanded: true,
      trailing: const SizedBox(),
      title: IntrinsicHeight(
          child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.symbol,
                      style:
                          GicTextStyle.label.copyWith(color: GicColors.black),
                    ),
                    const VerticalDivider(
                      color: GicColors.white,
                      thickness: 2,
                    ),
                    Text(
                      item.action.toUpperCase(),
                      style: GicTextStyle.label.copyWith(
                          color: (item.action.toUpperCase() == 'BUY')
                              ? GicColors.green
                              : GicColors.red),
                    ),
                  ],
                ),
              ),
              _openCloseOrder(item.open, item.close)
            ],
          ),
          Row(
            children: [
              const VerticalDivider(
                color: GicColors.black4,
                thickness: 2,
              ).padding(right: 10),
              Column(
                children: [
                  Text(
                    item.profit.toPriceFormat(),
                    style: GicTextStyle.label.copyWith(
                        color: item.profit.isNegative
                            ? GicColors.red
                            : GicColors.green),
                  ).alignment(Alignment.center),
                  Text('Profit/Loss'.tr, style: GicTextStyle.label)
                      .alignment(Alignment.center),
                ],
              ),
            ],
          ),
        ],
      )),
      children: <Widget>[
        ListTile(
          title: _additionalInfo(
            item.stopLoss,
            item.takeProfit,
            item.openDate.toDefaultFormat(),
            item.closeDate.toDefaultFormat(),
            item.swap,
          ),
        ).backgroundColor(const Color(0xFFE8E8E8).withOpacity(.5)),
      ],
    );
  }

  Widget _openCloseOrder(priceOpen, priceClose) {
    return Row(
      children: [
        Text(
          priceOpen.toString(),
          style: GicTextStyle.label,
        ),
        SvgPicture.asset(Assets.lIconlyArrowRight).padding(left: 8, right: 8),
        Text(priceClose.toString(), style: GicTextStyle.label),
      ],
    );
  }

  Widget _additionalInfo(priceSl, priceTp, openDate, closeDate, swap) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Stop Loss'.tr,
                  style: smallLabel,
                ),
                Text(
                  priceSl.toString(),
                  style: smallLabel.copyWith(color: GicColors.black2),
                ).padding(left: 8),
              ],
            ),
            Row(
              children: [
                Text(
                  'socialTrade.openDate'.tr,
                  style: smallLabel,
                ),
                Text(
                  openDate,
                  style: smallLabel.copyWith(color: GicColors.black2),
                ).padding(left: 8),
              ],
            ),
            Row(
              children: [
                Text(
                  'socialTrade.closeDate'.tr,
                  style: smallLabel,
                ),
                Text(
                  closeDate,
                  style: smallLabel.copyWith(color: GicColors.black2),
                ).padding(left: 8),
              ],
            ),
          ],
        ),
        IntrinsicHeight(
          child: Row(
            children: [
              const VerticalDivider(
                color: GicColors.black4,
                thickness: 2,
              ).padding(left: 16, right: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Take Profit'.tr,
                        style: smallLabel,
                      ),
                      Text(
                        priceTp.toString(),
                        style: smallLabel.copyWith(color: GicColors.black2),
                      ).padding(left: 8),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Swap'.tr,
                        style: smallLabel,
                      ),
                      Text(
                        swap.toString(),
                        style: smallLabel.copyWith(color: GicColors.black2),
                      ).padding(left: 8),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
