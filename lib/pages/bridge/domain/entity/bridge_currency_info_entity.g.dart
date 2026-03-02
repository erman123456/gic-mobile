// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bridge_currency_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BridgeCurrencyInfoEntity _$BridgeCurrencyInfoEntityFromJson(
        Map<String, dynamic> json) =>
    BridgeCurrencyInfoEntity(
      id: json['id'] as int,
      iso: json['iso'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      balance: json['balance'] as num,
    );

Map<String, dynamic> _$BridgeCurrencyInfoEntityToJson(
        BridgeCurrencyInfoEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'iso': instance.iso,
      'description': instance.description,
      'icon': instance.icon,
      'balance': instance.balance,
    };
