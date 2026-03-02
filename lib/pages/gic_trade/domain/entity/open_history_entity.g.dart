// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OpenHistoryListEntity _$OpenHistoryListEntityFromJson(
        Map<String, dynamic> json) =>
    OpenHistoryListEntity(
      openDate: json['open_date'] as String,
      closeDate: json['close_date'] as String,
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      lost: json['lost'] as num,
      stopLost: json['stop_lost'] as num,
      takeProfit: json['take_profit'] as num,
      open: json['open'] as num,
      close: json['close'] as num,
      pips: json['pips'] as num,
      profit: json['profit'] as num,
      digits: json['digits'] as num,
    );

Map<String, dynamic> _$OpenHistoryListEntityToJson(
        OpenHistoryListEntity instance) =>
    <String, dynamic>{
      'open_date': instance.openDate,
      'close_date': instance.closeDate,
      'symbol': instance.symbol,
      'action': instance.action,
      'lost': instance.lost,
      'stop_lost': instance.stopLost,
      'take_profit': instance.takeProfit,
      'open': instance.open,
      'close': instance.close,
      'pips': instance.pips,
      'profit': instance.profit,
      'digits': instance.digits,
    };
