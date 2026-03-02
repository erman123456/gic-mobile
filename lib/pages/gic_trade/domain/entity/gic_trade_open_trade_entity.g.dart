// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gic_trade_open_trade_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GicTradeOpenTradeEntity _$GicTradeOpenTradeEntityFromJson(
        Map<String, dynamic> json) =>
    GicTradeOpenTradeEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) =>
              GicTradeOpenTradeItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GicTradeOpenTradeEntityToJson(
        GicTradeOpenTradeEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

GicTradeOpenTradeItemEntity _$GicTradeOpenTradeItemEntityFromJson(
        Map<String, dynamic> json) =>
    GicTradeOpenTradeItemEntity(
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      timecreate: DateTime.parse(json['timecreate'] as String),
      priceopen: json['priceopen'] as num,
      pricecurrent: json['pricecurrent'] as num,
      pricesl: json['pricesl'] as num,
      pricetp: json['pricetp'] as num,
      lots: json['lots'] as num,
      profit: json['profit'] as num,
      swap: json['swap'] as num,
    );

Map<String, dynamic> _$GicTradeOpenTradeItemEntityToJson(
        GicTradeOpenTradeItemEntity instance) =>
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
