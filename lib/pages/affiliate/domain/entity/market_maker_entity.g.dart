// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_maker_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketMakerEntity _$MarketMakerEntityFromJson(Map<String, dynamic> json) =>
    MarketMakerEntity(
      allTime: json['all_time'] as num,
      lastWeek: json['last_week'] as num,
      lastMonth: json['last_month'] as num,
    );

Map<String, dynamic> _$MarketMakerEntityToJson(MarketMakerEntity instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'last_week': instance.lastWeek,
      'last_month': instance.lastMonth,
    };
