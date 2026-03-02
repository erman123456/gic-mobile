// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_maker_free_sharing_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketMakerFreeSharingEntity _$MarketMakerFreeSharingEntityFromJson(
        Map<String, dynamic> json) =>
    MarketMakerFreeSharingEntity(
      allTime: json['all_time'] as num,
      lastWeek: json['last_week'] as num,
      lastMonth: json['last_month'] as num,
    );

Map<String, dynamic> _$MarketMakerFreeSharingEntityToJson(
        MarketMakerFreeSharingEntity instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'last_week': instance.lastWeek,
      'last_month': instance.lastMonth,
    };
