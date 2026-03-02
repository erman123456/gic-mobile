// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fund_transfer_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FundTransferAccountEntity _$FundTransferAccountEntityFromJson(
        Map<String, dynamic> json) =>
    FundTransferAccountEntity(
      type: json['type'] as String,
      value: json['value'] as String,
      name: json['name'] as String,
      credit: json['credit'] as num?,
      balance: json['balance'] as num,
      isUsedPromoCode: json['is_used_promo_code'] as bool,
    );

Map<String, dynamic> _$FundTransferAccountEntityToJson(
        FundTransferAccountEntity instance) =>
    <String, dynamic>{
      'type': instance.type,
      'value': instance.value,
      'name': instance.name,
      'credit': instance.credit,
      'balance': instance.balance,
      'is_used_promo_code': instance.isUsedPromoCode,
    };
