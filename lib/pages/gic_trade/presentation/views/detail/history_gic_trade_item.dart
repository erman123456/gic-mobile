import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/gic_trade_history_entity.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/vertical_divider.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryGicTradeItem extends StatelessWidget {
  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  final GicTradeHistoryItemEntity item;

  HistoryGicTradeItem(this.item, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: titleWidget(),
      children: [childrenWidget().padding(horizontal: 16)],
    );
  }

  Widget titleWidget() {
    return [
      [
        Row(
          children: [
            Text(
              item.symbol,
              style: GicTextStyle.label.copyWith(color: GicColors.black),
            ),
            const SizedBox(width: 4),
            Text(
              item.action.toUpperCase(),
              style: GicTextStyle.label.copyWith(
                color: (item.action.toUpperCase() == 'BUY')
                    ? GicColors.green
                    : GicColors.red,
              ),
            ).padding(horizontal: 10),
            Text(
              item.lots.toPriceFormat(),
              style: GicTextStyle.label.copyWith(
                color: (item.action.toUpperCase() == 'BUY')
                    ? GicColors.green
                    : GicColors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _openCloseOrder().alignment(Alignment.centerLeft),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
      [
        Text(
          '${Jiffy(item.openDate.toString()).yMMMd} ${Jiffy(item.openDate.toString()).Hms}',
          style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
        ),
        const SizedBox(height: 4),
        Text(
          item.profit.toPriceFormat(),
          style: GicTextStyle.label.copyWith(
              color: item.profit.isNegative ? GicColors.red : GicColors.green),
        ).alignment(Alignment.center)
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.end)
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween);
  }

  Widget childrenWidget() {
    return LayoutGrid(
      columnSizes: [auto, 25.px, auto],
      rowSizes: [40.px, auto],
      children: [
        GridPlacement(
          columnStart: 0,
          rowStart: 0,
          child: [
            _itemWidget(
              label: 'form.createSignal.stopLoss'.tr,
              value: item.stopLoss.toPriceFormat(),
            ),
            _itemWidget(
              label: 'Open'.tr,
              value: item.open.toPriceFormat(),
            ),
            _itemWidget(
              label: 'Pips'.tr,
              value: item.pips.toPriceFormat(),
            ),
          ].toColumn(),
        ),
        GridPlacement(
          columnStart: 1,
          rowStart: 0,
          child: const VerticalDivider(height: 30, width: 3)
              .padding(horizontal: 10),
        ),
        GridPlacement(
          columnStart: 2,
          rowStart: 0,
          child: [
            _itemWidget(
              label: 'form.createSignal.takeProfit'.tr,
              value: item.takeProfit.toPriceFormat(),
            ),
            _itemWidget(
              label: 'label.swap'.tr,
              value: item.swap.toPriceFormat(),
            ),
            _itemWidget(
              label: 'label.commission'.tr,
              value: item.commission.toPriceFormat(),
            ),
          ].toColumn(),
        ),
      ],
    );
  }

  Widget _openCloseOrder() {
    return [
      Text(item.open.toPriceFormat(), style: GicTextStyle.label),
      SvgPicture.asset(
        Assets.lIconlyArrowRight,
        width: 24,
        height: 24,
      ).padding(horizontal: 10).alignment(Alignment.center),
      Text(item.close.toPriceFormat(), style: GicTextStyle.label),
    ].toRow();
  }

  Widget _itemWidget({required String label, required String value}) {
    return [
      Text(
        label,
        style: smallLabel,
      ),
      Text(
        value,
        style: smallLabel.copyWith(color: GicColors.black2),
      ),
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween);
  }
}
