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

class OpenPositionSection extends GetView<MyAccountController> {
  OpenPositionSection({Key? key}) : super(key: key);

  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  @override
  Widget build(BuildContext context) {
    final providerRefresh = controller.openPositionRefresh;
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
            final currItem = controller.openPositionRefresh.itemList[i];
            final timecreate = currItem.timecreate;
            final symbol = currItem.symbol.toString();
            final action = currItem.action.toString();
            final priceSl = currItem.pricesl.toPriceFormat();
            final priceTp = currItem.pricetp.toPriceFormat();
            final priceOpen = currItem.priceopen.toPriceFormat();
            final priceCurrent = currItem.pricecurrent.toPriceFormat();
            final profit = currItem.profit;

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
                      _openCloseOrder(priceOpen, priceCurrent)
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
                      priceSl, priceTp, timecreate.toDefaultFormat(), profit),
                ).backgroundColor(GicColors.black5),
              ],
            );
          },
        );
      }),
    );
  }

  Widget _openCloseOrder(priceOpen, priceCurrent) {
    return Row(
      children: [
        Text(
          priceOpen.toString(),
          style: GicTextStyle.label,
        ),
        SvgPicture.asset(Assets.lIconlyArrowRight).padding(left: 8, right: 8),
        Text(priceCurrent.toString(), style: GicTextStyle.label),
      ],
    );
  }

  Widget _additionalInfo(priceSl, priceTp, openDate, swap) {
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
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
