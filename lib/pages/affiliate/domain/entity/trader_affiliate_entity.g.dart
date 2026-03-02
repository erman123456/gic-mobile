// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trader_affiliate_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TraderAffiliateEntity _$TraderAffiliateEntityFromJson(
        Map<String, dynamic> json) =>
    TraderAffiliateEntity(
      allTime: json['all_time'] as num,
      lastWeek: json['last_week'] as num,
      lastMonth: json['last_month'] as num,
    );

Map<String, dynamic> _$TraderAffiliateEntityToJson(
        TraderAffiliateEntity instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'last_week': instance.lastWeek,
      'last_month': instance.lastMonth,
    };
