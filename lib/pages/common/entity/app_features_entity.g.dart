// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_features_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppFeaturesEntity _$AppFeaturesEntityFromJson(Map<String, dynamic> json) =>
    AppFeaturesEntity(
      id: json['id'] as int,
      isActive: json['is_active'] as bool,
      name: json['name'] as String,
      key: json['key'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$AppFeaturesEntityToJson(AppFeaturesEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'is_active': instance.isActive,
      'name': instance.name,
      'key': instance.key,
      'description': instance.description,
    };
