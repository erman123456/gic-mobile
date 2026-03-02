// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_order_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenOrderEntity _$OpenOrderEntityFromJson(Map<String, dynamic> json) =>
    OpenOrderEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => OpenOrderItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OpenOrderEntityToJson(OpenOrderEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

OpenOrderItemEntity _$OpenOrderItemEntityFromJson(Map<String, dynamic> json) =>
    OpenOrderItemEntity(
      openDate: DateTime.parse(json['open_date'] as String),
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      lots: json['lots'] as String,
      openPrice: json['open_price'] as num,
      sl: json['sl'] as num,
      tp: json['tp'] as num,
    );

Map<String, dynamic> _$OpenOrderItemEntityToJson(
        OpenOrderItemEntity instance) =>
    <String, dynamic>{
      'open_date': instance.openDate.toIso8601String(),
      'symbol': instance.symbol,
      'action': instance.action,
      'lots': instance.lots,
      'open_price': instance.openPrice,
      'sl': instance.sl,
      'tp': instance.tp,
    };
