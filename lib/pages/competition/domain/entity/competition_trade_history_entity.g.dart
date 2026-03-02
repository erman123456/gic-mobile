// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_trade_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionTradeHistoryEntity _$CompetitionTradeHistoryEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionTradeHistoryEntity(
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      openDate: DateTime.parse(json['open_date'] as String),
      closeDate: DateTime.parse(json['close_date'] as String),
      stopLoss: json['stop_loss'] as num,
      takeProfit: json['take_profit'] as num,
      open: json['open'] as num,
      close: json['close'] as num,
      lots: json['lots'] as num,
      pips: json['pips'] as num,
      profit: json['profit'] as num,
      digits: json['digits'] as num,
      swap: json['swap'] as num,
    );

Map<String, dynamic> _$CompetitionTradeHistoryEntityToJson(
        CompetitionTradeHistoryEntity instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'action': instance.action,
      'open_date': instance.openDate.toIso8601String(),
      'close_date': instance.closeDate.toIso8601String(),
      'stop_loss': instance.stopLoss,
      'take_profit': instance.takeProfit,
      'open': instance.open,
      'close': instance.close,
      'lots': instance.lots,
      'pips': instance.pips,
      'profit': instance.profit,
      'digits': instance.digits,
      'swap': instance.swap,
    };
