import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/my_account_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryTradeSection extends GetView<MyAccountController> {
  HistoryTradeSection({Key? key}) : super(key: key);

  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  @override
  Widget build(BuildContext context) {
    final providerRefresh = controller.historyRefresh;
    return SmartRefresher(
      key: providerRefresh.globalKey,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => providerRefresh.loadMore(),
      onRefresh: () => providerRefresh.refresh(),
      controller: providerRefresh.refreshCtrl,
      child: Obx(() {
        if (providerRefresh.itemList.isEmpty &&
            !providerRefresh.refreshCtrl.isLoading &&
            !providerRefresh.refreshCtrl.isRefresh) {
          return PageBlankView(
            title: 'openTrade.nothing.title'.tr,
            subTitle: 'openTrade.nothing.subTitle'.tr,
            imageSvg: Assets.panaIllustInvestmentData,
            width: 200,
            height: 200,
          ).center();
        }

        return ListView.separated(
            physics: const ClampingScrollPhysics(),
            itemCount: providerRefresh.itemList.length,
            shrinkWrap: true,
            separatorBuilder: (_, __) => const Divider(height: 4),
            itemBuilder: (_, i) {
              final currItem = controller.historyRefresh.itemList[i];
              final openDate = currItem.openDate;
              final closeDate = currItem.closeDate;
              final symbol = currItem.symbol.toString();
              final action = currItem.action.toString();
              final priceSl = currItem.stopLoss.toPriceFormat();
              final priceTp = currItem.takeProfit.toPriceFormat();
              final priceOpen = currItem.open.toPriceFormat();
              final priceClose = currItem.close.toPriceFormat();
              final profit = currItem.profit;
              final swap = currItem.swap;

              return ExpansionTile(
                initiallyExpanded: false,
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
                                symbol,
                                style: GicTextStyle.label
                                    .copyWith(color: GicColors.black),
                              ),
                              const VerticalDivider(
                                color: GicColors.white,
                                thickness: 2,
                              ),
                              Text(
                                action.toUpperCase(),
                                style: GicTextStyle.label.copyWith(
                                    color: (action.toUpperCase() == 'BUY')
                                        ? GicColors.green
                                        : GicColors.red),
                              ),
                            ],
                          ),
                        ),
                        _openCloseOrder(priceOpen, priceClose)
                      ],
                    ),
                    Row(
                      children: [
                        const VerticalDivider(
                          color: GicColors.black5,
                          thickness: 2,
                        ).padding(right: 10),
                        Column(
                          children: [
                            Text(
                              profit.toPriceFormat(),
                              style: GicTextStyle.label.copyWith(
                                  color: profit.isNegative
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
                        priceSl,
                        priceTp,
                        openDate.toDefaultFormat(),
                        closeDate.toDefaultFormat(),
                        swap),
                  ).backgroundColor(GicColors.black5),
                ],
              );
            });
      }),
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
