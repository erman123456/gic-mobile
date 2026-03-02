// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trading_cashback_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TradingCashbackEntity _$TradingCashbackEntityFromJson(
        Map<String, dynamic> json) =>
    TradingCashbackEntity(
      allTime: json['all_time'] as num,
      lastWeek: json['last_week'] as num,
      lastMonth: json['last_month'] as num,
    );

Map<String, dynamic> _$TradingCashbackEntityToJson(
        TradingCashbackEntity instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'last_week': instance.lastWeek,
      'last_month': instance.lastMonth,
    };
