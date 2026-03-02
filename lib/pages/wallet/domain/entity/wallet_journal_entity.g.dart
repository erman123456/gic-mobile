// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_journal_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletJournalEntity _$WalletJournalEntityFromJson(Map<String, dynamic> json) =>
    WalletJournalEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => WalletJournalItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WalletJournalEntityToJson(
        WalletJournalEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

WalletJournalItem _$WalletJournalItemFromJson(Map<String, dynamic> json) =>
    WalletJournalItem(
      id: json['id'] as num,
      memberId: json['member_id'] as num,
      actTypeId: $enumDecode(_$WalletTxTypeEnumMap, json['act_type_id']),
      actTableId: json['act_table_id'] as num,
      amount: json['amount'] as num,
      amountType: $enumDecode(_$AmountTypeEnumMap, json['amount_type']),
      status: json['status'] as num,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      statusValue: json['status_value'] as String,
      action: json['action'] as String,
      amountCurrency: json['amount_currency'] as num?,
      amountCurrencyIso: json['amount_currency_iso'] as String?,
      depositPrice: json['deposit_price'] as num?,
      exchangeCurrencyFrom: json['exchange_currency_from'] as String?,
      exchangeCurrencyTo: json['exchange_currency_to'] as String?,
      exchangeAmount: json['exchange_amount'] as num?,
      fundTransferFromAccount: json['fund_transfer_from_account'] as String?,
      fundTransferToAccount: json['fund_transfer_to_account'] as String?,
      cryptoTransferFromAddress:
          json['crypto_transfer_from_address'] as String?,
      cryptoTransferToAddress: json['crypto_transfer_to_address'] as String?,
      withdrawPrice: json['withdraw_price'] as num?,
      voucherType: json['voucher_type'] as String?,
      socialTradeFollowerEmail: json['social_trade_follower_email'] as String?,
      socialTradeMasterName: json['social_trade_master_name'] as String?,
      socialTradeType: json['social_trade_type'] as String?,
    );

Map<String, dynamic> _$WalletJournalItemToJson(WalletJournalItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'member_id': instance.memberId,
      'act_type_id': _$WalletTxTypeEnumMap[instance.actTypeId]!,
      'act_table_id': instance.actTableId,
      'amount': instance.amount,
      'amount_type': _$AmountTypeEnumMap[instance.amountType]!,
      'amount_currency': instance.amountCurrency,
      'amount_currency_iso': instance.amountCurrencyIso,
      'deposit_price': instance.depositPrice,
      'exchange_currency_from': instance.exchangeCurrencyFrom,
      'exchange_currency_to': instance.exchangeCurrencyTo,
      'exchange_amount': instance.exchangeAmount,
      'fund_transfer_from_account': instance.fundTransferFromAccount,
      'fund_transfer_to_account': instance.fundTransferToAccount,
      'crypto_transfer_from_address': instance.cryptoTransferFromAddress,
      'crypto_transfer_to_address': instance.cryptoTransferToAddress,
      'withdraw_price': instance.withdrawPrice,
      'voucher_type': instance.voucherType,
      'social_trade_follower_email': instance.socialTradeFollowerEmail,
      'social_trade_master_name': instance.socialTradeMasterName,
      'social_trade_type': instance.socialTradeType,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'status_value': instance.statusValue,
      'action': instance.action,
    };

const _$WalletTxTypeEnumMap = {
  WalletTxType.all: 0,
  WalletTxType.withdraw: 1,
  WalletTxType.deposit: 2,
  WalletTxType.transfer: 3,
  WalletTxType.fundTransfer: 4,
  WalletTxType.exchange: 5,
  WalletTxType.voucher: 6,
  WalletTxType.socialTrade: 7,
  WalletTxType.initialDeposit: 8,
};

const _$AmountTypeEnumMap = {
  AmountType.balanceIn: 'balance_in',
  AmountType.balanceOut: 'balance_out',
};
