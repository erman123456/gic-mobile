// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_type_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestTypeListEntity _$RequestTypeListEntityFromJson(
        Map<String, dynamic> json) =>
    RequestTypeListEntity(
      id: json['id'] as int,
      key: json['key'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imagePath: json['image_path'] as String,
    );

Map<String, dynamic> _$RequestTypeListEntityToJson(
        RequestTypeListEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'key': instance.key,
      'name': instance.name,
      'description': instance.description,
      'image_path': instance.imagePath,
    };
