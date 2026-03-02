// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_value_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeValueEntity _$ExchangeValueEntityFromJson(Map<String, dynamic> json) =>
    ExchangeValueEntity(
      price: json['price'] as num,
      accquired: json['accquired'] as num,
      netbuy: json['netbuy'] as num,
      fee: json['fee'] as num,
    );

Map<String, dynamic> _$ExchangeValueEntityToJson(
        ExchangeValueEntity instance) =>
    <String, dynamic>{
      'price': instance.price,
      'accquired': instance.accquired,
      'netbuy': instance.netbuy,
      'fee': instance.fee,
    };
