// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_trade_open_trade_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionTradeOpenPositionEntity _$CompetitionTradeOpenPositionEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionTradeOpenPositionEntity(
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      timecreate: DateTime.parse(json['timecreate'] as String),
      priceopen: json['priceopen'] as num,
      pricecurrent: json['pricecurrent'] as num,
      pricesl: json['pricesl'] as num,
      pricetp: json['pricetp'] as num,
      lots: json['lots'] as num,
      profit: json['profit'] as num,
    );

Map<String, dynamic> _$CompetitionTradeOpenPositionEntityToJson(
        CompetitionTradeOpenPositionEntity instance) =>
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
    };
