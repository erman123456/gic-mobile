// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_bonus_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailBonusEntity _$DetailBonusEntityFromJson(Map<String, dynamic> json) =>
    DetailBonusEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => DetailBonusItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DetailBonusEntityToJson(DetailBonusEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

DetailBonusItemEntity _$DetailBonusItemEntityFromJson(
        Map<String, dynamic> json) =>
    DetailBonusItemEntity(
      batch: json['batch'] as int,
      bonus: json['bonus'] as num,
      payTime: DateTime.parse(json['pay_time'] as String),
    );

Map<String, dynamic> _$DetailBonusItemEntityToJson(
        DetailBonusItemEntity instance) =>
    <String, dynamic>{
      'batch': instance.batch,
      'bonus': instance.bonus,
      'pay_time': instance.payTime.toIso8601String(),
    };
