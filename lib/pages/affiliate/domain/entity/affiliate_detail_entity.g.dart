// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'affiliate_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AffiliateDetailEntity _$AffiliateDetailEntityFromJson(
        Map<String, dynamic> json) =>
    AffiliateDetailEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => DetailItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AffiliateDetailEntityToJson(
        AffiliateDetailEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

DetailItemEntity _$DetailItemEntityFromJson(Map<String, dynamic> json) =>
    DetailItemEntity(
      email: json['email'] as String,
      traderAffiliate: json['trader_affiliate'] as num,
      marketMakerAffiliate: json['market_maker_affiliate'] as num,
      marketMakerFee: json['market_maker_fee'] as num,
      total: json['total'] as num,
    );

Map<String, dynamic> _$DetailItemEntityToJson(DetailItemEntity instance) =>
    <String, dynamic>{
      'email': instance.email,
      'trader_affiliate': instance.traderAffiliate,
      'market_maker_affiliate': instance.marketMakerAffiliate,
      'market_maker_fee': instance.marketMakerFee,
      'total': instance.total,
    };
