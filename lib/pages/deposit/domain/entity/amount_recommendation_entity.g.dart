// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'amount_recommendation_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AmountRecommendationEntity _$AmountRecommendationEntityFromJson(
        Map<String, dynamic> json) =>
    AmountRecommendationEntity(
      idr: (json['idr'] as List<dynamic>)
          .map((e) => AmountEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      gict: (json['gict'] as List<dynamic>)
          .map((e) => AmountEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      minimumAmount: MinAmountEntity.fromJson(
          json['minimum_amount'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AmountRecommendationEntityToJson(
        AmountRecommendationEntity instance) =>
    <String, dynamic>{
      'idr': instance.idr.map((e) => e.toJson()).toList(),
      'gict': instance.gict.map((e) => e.toJson()).toList(),
      'minimum_amount': instance.minimumAmount.toJson(),
    };

AmountEntity _$AmountEntityFromJson(Map<String, dynamic> json) => AmountEntity(
      id: json['id'] as int,
      amount: (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$AmountEntityToJson(AmountEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
    };

MinAmountEntity _$MinAmountEntityFromJson(Map<String, dynamic> json) =>
    MinAmountEntity(
      gict: (json['gict'] as num).toDouble(),
      idr: (json['idr'] as num).toDouble(),
    );

Map<String, dynamic> _$MinAmountEntityToJson(MinAmountEntity instance) =>
    <String, dynamic>{
      'gict': instance.gict,
      'idr': instance.idr,
    };
