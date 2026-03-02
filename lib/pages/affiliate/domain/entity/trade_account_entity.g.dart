// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trade_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TradeAccountEntity _$TradeAccountEntityFromJson(Map<String, dynamic> json) =>
    TradeAccountEntity(
      accountNumber: json['account_number'] as int,
      accountType: json['account_type'] as String,
      equity: (json['equity'] as num?)?.toDouble(),
      image: json['image'] as String,
      balance: (json['balance'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$TradeAccountEntityToJson(TradeAccountEntity instance) =>
    <String, dynamic>{
      'account_number': instance.accountNumber,
      'account_type': instance.accountType,
      'equity': instance.equity,
      'balance': instance.balance,
      'image': instance.image,
    };
