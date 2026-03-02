// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'module_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModuleEntity _$ModuleEntityFromJson(Map<String, dynamic> json) => ModuleEntity(
      moduleNumber: json['module_number'] as int,
      title: json['title'] as String,
      image: json['image'] as String,
      link: json['link'] as String,
      author: json['author'] as String,
      publishedAt: json['published_at'] as String,
      moduleName: json['module_name'] as String,
    );

Map<String, dynamic> _$ModuleEntityToJson(ModuleEntity instance) =>
    <String, dynamic>{
      'module_number': instance.moduleNumber,
      'title': instance.title,
      'image': instance.image,
      'link': instance.link,
      'author': instance.author,
      'published_at': instance.publishedAt,
      'module_name': instance.moduleName,
    };
