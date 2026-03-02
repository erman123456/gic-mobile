// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_category_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionCategoryEntity _$CompetitionCategoryEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionCategoryEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      minimumEquity: (json['minimum_equity'] as num).toDouble(),
      finalMinimumEquity: json['final_minimum_equity'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$CompetitionCategoryEntityToJson(
        CompetitionCategoryEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'minimum_equity': instance.minimumEquity,
      'final_minimum_equity': instance.finalMinimumEquity,
      'description': instance.description,
    };
