// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_detail_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterActivityEntity _$MasterActivityEntityFromJson(
        Map<String, dynamic> json) =>
    MasterActivityEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) =>
              MasterActivityItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MasterActivityEntityToJson(
        MasterActivityEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

MasterActivityItemEntity _$MasterActivityItemEntityFromJson(
        Map<String, dynamic> json) =>
    MasterActivityItemEntity(
      openDate: DateTime.parse(json['open_date'] as String),
      closeDate: DateTime.parse(json['close_date'] as String),
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      lots: json['lots'] as num,
      stopLoss: json['stop_loss'] as num,
      takeProfit: json['take_profit'] as num,
      open: json['open'] as num,
      close: json['close'] as num,
      pips: json['pips'] as num,
      profit: json['profit'] as num,
      digits: json['digits'] as num,
    );

Map<String, dynamic> _$MasterActivityItemEntityToJson(
        MasterActivityItemEntity instance) =>
    <String, dynamic>{
      'open_date': instance.openDate.toIso8601String(),
      'close_date': instance.closeDate.toIso8601String(),
      'symbol': instance.symbol,
      'action': instance.action,
      'lots': instance.lots,
      'stop_loss': instance.stopLoss,
      'take_profit': instance.takeProfit,
      'open': instance.open,
      'close': instance.close,
      'pips': instance.pips,
      'profit': instance.profit,
      'digits': instance.digits,
    };
