// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_trading_cashback_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailTradingCashbackEntity _$DetailTradingCashbackEntityFromJson(
        Map<String, dynamic> json) =>
    DetailTradingCashbackEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => DetailTradingCashbackItemEntity.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DetailTradingCashbackEntityToJson(
        DetailTradingCashbackEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

DetailTradingCashbackItemEntity _$DetailTradingCashbackItemEntityFromJson(
        Map<String, dynamic> json) =>
    DetailTradingCashbackItemEntity(
      payTime: DateTime.parse(json['pay_time'] as String),
      login: json['login'] as num,
      symbol: json['symbol'] as String,
      closeVolume: json['close_volume'] as num,
      traderComm: json['trader_comm'] as num,
      netComm: json['net_comm'] as num,
    );

Map<String, dynamic> _$DetailTradingCashbackItemEntityToJson(
        DetailTradingCashbackItemEntity instance) =>
    <String, dynamic>{
      'pay_time': instance.payTime.toIso8601String(),
      'login': instance.login,
      'symbol': instance.symbol,
      'close_volume': instance.closeVolume,
      'trader_comm': instance.traderComm,
      'net_comm': instance.netComm,
    };
