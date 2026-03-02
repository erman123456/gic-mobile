// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_master_trade_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateMasterTradeAccountEntity _$CreateMasterTradeAccountEntityFromJson(
        Map<String, dynamic> json) =>
    CreateMasterTradeAccountEntity(
      accountNumber: json['account_number'] as int,
      accountType: json['account_type'] as String,
      image: json['image'] as String,
      equity: (json['equity'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
    );

Map<String, dynamic> _$CreateMasterTradeAccountEntityToJson(
        CreateMasterTradeAccountEntity instance) =>
    <String, dynamic>{
      'account_number': instance.accountNumber,
      'account_type': instance.accountType,
      'image': instance.image,
      'equity': instance.equity,
      'balance': instance.balance,
    };
