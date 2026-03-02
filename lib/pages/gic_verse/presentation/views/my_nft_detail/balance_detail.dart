import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/account_detail_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class BalanceDetail extends GetView<MyNftDetailController> {
  const BalanceDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final data = controller.mmDetail.value;

      if (data == null) {
        return DefaultShimmer(width: 1.sw, height: 64);
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Market Maker Performance', style: GicTextStyle.body4),
          const SizedBox(height: 6),
          LayoutGrid(
            columnSizes: [1.fr, .7.fr],
            rowSizes: [75.px, 75.px],
            columnGap: 16,
            rowGap: 16,
            children: [
              GridPlacement(
                rowSpan: 2,
                child: _detailSection(data),
              ),
              _profitWidget(
                title: 'Profit / Loss (${'label.last7days'.tr})',
                value: '${data.profit} GICT',
              ),
              _profitWidget(
                title: 'All Time Realized Profit',
                value: '${data.totalProfit} GICT',
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _detailItem({
    required String title,
    required String value,
    bool isAlignEnd = false,
  }) {
    return Column(
      crossAxisAlignment:
          isAlignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text('$title :', style: GicTextStyle.body4),
        Text(
          value,
          style: GicTextStyle.body5.copyWith(color: GicColors.orange1),
          textAlign: isAlignEnd ? TextAlign.end : null,
        ),
      ],
    ).padding(vertical: 2);
  }

  Widget _profitWidget({required String title, required String value}) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title, style: GicTextStyle.caption2),
        Text(value, style: GicTextStyle.body2),
      ],
    ).padding(horizontal: 8, vertical: 4).decorated(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: GicColors.black4),
        );
  }

  Widget _detailSection(AccountDetailEntity data) {
    return Table(
      children: [
        TableRow(
          children: [
            _detailItem(
              title: 'Equity',
              value: '${data.equity} GICT',
            ),
            _detailItem(
              title: 'Margin',
              value: '${data.margin}',
              isAlignEnd: true,
            ),
          ],
        ),
        TableRow(
          children: [
            _detailItem(title: 'Balance', value: '${data.balance}'),
            _detailItem(
              title: 'Free Margin',
              value: '${data.marginFree}',
              isAlignEnd: true,
            ),
          ],
        ),
        TableRow(
          children: [
            _detailItem(title: 'Leverage', value: data.leverage),
            _detailItem(
              title: 'Level Margin',
              value: '${data.marginLevel}',
              isAlignEnd: true,
            ),
          ],
        ),
      ],
    ).padding(horizontal: 8, vertical: 4).center().decorated(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: GicColors.black4),
        );
  }
}
