// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gic_trade_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GicTradeHistoryEntity _$GicTradeHistoryEntityFromJson(
        Map<String, dynamic> json) =>
    GicTradeHistoryEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) =>
              GicTradeHistoryItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GicTradeHistoryEntityToJson(
        GicTradeHistoryEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

GicTradeHistoryItemEntity _$GicTradeHistoryItemEntityFromJson(
        Map<String, dynamic> json) =>
    GicTradeHistoryItemEntity(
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
      commission: json['commission'] as num,
    );

Map<String, dynamic> _$GicTradeHistoryItemEntityToJson(
        GicTradeHistoryItemEntity instance) =>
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
      'commission': instance.commission,
    };
