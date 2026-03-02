// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_bonus_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RankBonusEntity _$RankBonusEntityFromJson(Map<String, dynamic> json) =>
    RankBonusEntity(
      allTime: json['all_time'] as num,
      lastWeek: json['last_week'] as num,
      lastMonth: json['last_month'] as num,
    );

Map<String, dynamic> _$RankBonusEntityToJson(RankBonusEntity instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'last_week': instance.lastWeek,
      'last_month': instance.lastMonth,
    };
