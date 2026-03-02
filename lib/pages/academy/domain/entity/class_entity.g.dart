// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClassEntity _$ClassEntityFromJson(Map<String, dynamic> json) => ClassEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      slugName: json['slug_name'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$ClassEntityToJson(ClassEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug_name': instance.slugName,
      'image': instance.image,
    };
