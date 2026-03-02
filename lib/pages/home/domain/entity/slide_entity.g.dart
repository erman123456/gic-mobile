// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SlideEntity _$SlideEntityFromJson(Map<String, dynamic> json) => SlideEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => SlideItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SlideEntityToJson(SlideEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

SlideItem _$SlideItemFromJson(Map<String, dynamic> json) => SlideItem(
      id: json['id'] as int,
      title: json['title'] as String,
      author: json['author'] as String,
      imageUrl: json['image'] as String,
      link: json['link'] as String,
      publishedAt: DateTime.parse(json['published_at'] as String),
    );

Map<String, dynamic> _$SlideItemToJson(SlideItem instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author': instance.author,
      'image': instance.imageUrl,
      'link': instance.link,
      'published_at': instance.publishedAt.toIso8601String(),
    };
