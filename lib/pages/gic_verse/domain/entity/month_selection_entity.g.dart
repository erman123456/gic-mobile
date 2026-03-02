// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_selection_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthSelectionEntity _$MonthSelectionEntityFromJson(
        Map<String, dynamic> json) =>
    MonthSelectionEntity(
      id: json['id'] as int? ?? -1,
      month: json['month'] as String,
      year: json['year'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$MonthSelectionEntityToJson(
        MonthSelectionEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'month': instance.month,
      'year': instance.year,
      'name': instance.name,
    };
