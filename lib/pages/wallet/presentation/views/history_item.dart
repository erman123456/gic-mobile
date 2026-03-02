import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/wallet/domain/entity/wallet_journal_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';

class HistoryItem extends GetView<WalletController> {
  final WalletJournalItem item;

  final String action;
  final String updatedAt;
  final double amount;
  final String statusName;

  HistoryItem({
    Key? key,
    required this.item,
  })  : action = item.action,
        updatedAt =
            '${Jiffy(item.updatedAt).yMMMd}   ${Jiffy(item.updatedAt).Hms}',
        amount = item.amount.toDouble(),
        statusName = item.statusValue,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (item.actTypeId) {
      case WalletTxType.exchange:
        return _buildExchangeLayout();
      case WalletTxType.fundTransfer:
        return _buildFundTransferLayout();
      case WalletTxType.voucher:
        return _buildVoucherLayout();
      case WalletTxType.socialTrade:
        return _buildSocialTradeLayout();
      default:
        return _buildMovementLayout();
    }
  }

  Widget _buildMovementLayout() {
    final amountFormatted = amount.toPriceFormat();

    return LayoutGrid(
      rowSizes: const [auto, auto, auto],
      columnSizes: const [auto, auto],
      children: [
        Text(
          action,
          style: GicTextStyle.h6,
        ).alignment(Alignment.centerLeft).padding(bottom: 4),
        Text(
          updatedAt,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).alignment(Alignment.centerRight),
        Text(
          'wallet.total'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
        Text(
          '$amountFormatted ${item.amountCurrencyIso}',
          style: GicTextStyle.label.copyWith(
            color: _movementTextColor(item.amountType),
          ),
        ).alignment(Alignment.centerRight),
      ],
    );
  }

  Widget _buildExchangeLayout() {
    final amountCur1Formatted = amount.toPriceFormat();
    final exchangeCurFrom = item.exchangeCurrencyFrom;
    final exchangeCurTo = item.exchangeCurrencyTo;

    return LayoutGrid(
      rowSizes: const [auto, auto, auto],
      columnSizes: const [auto, auto],
      children: [
        Text(
          action,
          style: GicTextStyle.h6,
        ).alignment(Alignment.centerLeft).padding(bottom: 4),
        Text(
          updatedAt,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).alignment(Alignment.centerRight),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              exchangeCurFrom ?? '',
              style: GicTextStyle.label,
            ),
            SvgPicture.asset(
              Assets.lIconlyArrowRight,
              width: 14,
              height: 14,
            ).padding(horizontal: 2),
            Text(
              exchangeCurTo ?? '',
              style: GicTextStyle.label,
            ),
          ],
        ),
        Text(
          '$amountCur1Formatted $exchangeCurFrom',
          style: GicTextStyle.label.copyWith(color: GicColors.red),
        ).alignment(Alignment.centerRight),
      ],
    );
  }

  Widget _buildFundTransferLayout() {
    final amountWithCurrency =
        '${amount.toPriceFormat()} ${item.amountCurrencyIso ?? ''}';
    final fundTransferFrom = item.fundTransferFromAccount;
    final fundTransferTo = item.fundTransferToAccount;

    return LayoutGrid(
      rowSizes: const [auto, auto, auto, auto],
      columnSizes: const [auto, auto],
      children: [
        Text(
          action,
          style: GicTextStyle.h6,
        ).alignment(Alignment.centerLeft).padding(bottom: 4),
        Text(
          updatedAt,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).alignment(Alignment.centerRight),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              fundTransferFrom ?? '',
              style: GicTextStyle.label,
            ),
            SvgPicture.asset(
              Assets.lIconlyArrowRight,
              width: 14,
              height: 14,
            ).padding(horizontal: 2),
            Text(
              fundTransferTo ?? '',
              style: GicTextStyle.label,
            ),
          ],
        ),
        Text(
          amountWithCurrency,
          style: GicTextStyle.label.copyWith(
            color: _movementTextColor(item.amountType),
          ),
        ).alignment(Alignment.centerRight),
      ],
    );
  }

  Widget _buildVoucherLayout() {
    final amountFormatted = amount.toPriceFormat();

    return LayoutGrid(
      rowSizes: const [auto, auto, auto, auto],
      columnSizes: const [auto, auto],
      children: [
        Text(
          action,
          style: GicTextStyle.h6,
        ).alignment(Alignment.centerLeft).padding(bottom: 4),
        Text(
          updatedAt,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).alignment(Alignment.centerRight),
        Text(
          item.voucherType ?? '',
          style: GicTextStyle.label,
        ),
        Text(
          '$amountFormatted ${item.amountCurrencyIso}',
          style: GicTextStyle.label.copyWith(
            color: _movementTextColor(item.amountType),
          ),
        ).alignment(Alignment.centerRight),
      ],
    );
  }

  Widget _buildSocialTradeLayout() {
    // final amountFormatted = amount.toPriceFormat();

    return LayoutGrid(
      rowSizes: const [auto, auto, auto, auto, auto],
      columnSizes: const [auto, auto],
      children: [
        Text(
          action,
          style: GicTextStyle.h6,
        ).alignment(Alignment.centerLeft).padding(bottom: 4),
        Text(
          updatedAt,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).alignment(Alignment.centerRight),
        Text(
          item.socialTradeType ?? '',
          style: GicTextStyle.label,
        ),
        Text(
          item.socialTradeMasterName ?? '',
          style: GicTextStyle.label,
        ).alignment(Alignment.centerRight),
      ],
    );
  }

  Color _movementTextColor(AmountType amountType) {
    switch (amountType) {
      case AmountType.balanceIn:
        return GicColors.green;
      case AmountType.balanceOut:
        return GicColors.red;
      default:
        return GicColors.black1;
    }
  }
}
