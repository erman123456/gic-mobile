// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherHistoryEntity _$VoucherHistoryEntityFromJson(
        Map<String, dynamic> json) =>
    VoucherHistoryEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => HistoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$VoucherHistoryEntityToJson(
        VoucherHistoryEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

HistoryItem _$HistoryItemFromJson(Map<String, dynamic> json) => HistoryItem(
      amount: json['amount'] as num,
      voucherCode: json['voucher_code'] as String,
      redeemedAt: DateTime.parse(json['redeemed_at'] as String),
      amountCurrency: json['amount_currency'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$HistoryItemToJson(HistoryItem instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'voucher_code': instance.voucherCode,
      'redeemed_at': instance.redeemedAt.toIso8601String(),
      'amount_currency': instance.amountCurrency,
      'status': instance.status,
    };
