// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trade_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TradeAccountEntity _$TradeAccountEntityFromJson(Map<String, dynamic> json) =>
    TradeAccountEntity(
      loginNumber: json['login_number'] as String,
      balance: json['balance'] as num,
      type: json['type'] as String,
    );

Map<String, dynamic> _$TradeAccountEntityToJson(TradeAccountEntity instance) =>
    <String, dynamic>{
      'login_number': instance.loginNumber,
      'balance': instance.balance,
      'type': instance.type,
    };
