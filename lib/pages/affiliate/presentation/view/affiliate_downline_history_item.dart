import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:styled_widget/styled_widget.dart';

class AffiliateDownlineHistoryItem extends StatelessWidget {
  final GicTradeHistoryItemEntity item;

  AffiliateDownlineHistoryItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  @override
  Widget build(BuildContext context) {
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
              _openCloseOrder(
                item.open.toPriceFormat(),
                item.close.toPriceFormat(),
              )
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
            item.stopLoss.toPriceFormat(),
            item.takeProfit.toPriceFormat(),
            item.openDate.toDefaultFormat(),
            item.closeDate.toDefaultFormat(),
            item.swap,
          ),
        ).backgroundColor(GicColors.black5),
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
