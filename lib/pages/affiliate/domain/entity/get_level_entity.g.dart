// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_level_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetLevelEntity _$GetLevelEntityFromJson(Map<String, dynamic> json) =>
    GetLevelEntity(
      name: json['name'] as String,
      totalDownline: json['total_downline'] as num,
      detail: json['detail'] as String,
    );

Map<String, dynamic> _$GetLevelEntityToJson(GetLevelEntity instance) =>
    <String, dynamic>{
      'name': instance.name,
      'total_downline': instance.totalDownline,
      'detail': instance.detail,
    };
