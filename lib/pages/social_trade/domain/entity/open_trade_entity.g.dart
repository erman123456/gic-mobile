// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_trade_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenTradeEntity _$OpenTradeEntityFromJson(Map<String, dynamic> json) =>
    OpenTradeEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => OpenTradeItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OpenTradeEntityToJson(OpenTradeEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

OpenTradeItemEntity _$OpenTradeItemEntityFromJson(Map<String, dynamic> json) =>
    OpenTradeItemEntity(
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      timecreate: DateTime.parse(json['timecreate'] as String),
      priceopen: json['priceopen'] as num,
      pricecurrent: json['pricecurrent'] as num,
      pricesl: json['pricesl'] as num,
      pricetp: json['pricetp'] as num,
      lots: json['lots'] as String,
      profit: json['profit'] as num,
      swap: json['swap'] as num,
    );

Map<String, dynamic> _$OpenTradeItemEntityToJson(
        OpenTradeItemEntity instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'action': instance.action,
      'timecreate': instance.timecreate.toIso8601String(),
      'priceopen': instance.priceopen,
      'pricecurrent': instance.pricecurrent,
      'pricesl': instance.pricesl,
      'pricetp': instance.pricetp,
      'lots': instance.lots,
      'profit': instance.profit,
      'swap': instance.swap,
    };
