// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_prize_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionPrizeEntity _$CompetitionPrizeEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionPrizeEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      value: (json['value'] as num).toDouble(),
      description: json['description'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$CompetitionPrizeEntityToJson(
        CompetitionPrizeEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'value': instance.value,
      'description': instance.description,
      'image': instance.image,
    };
