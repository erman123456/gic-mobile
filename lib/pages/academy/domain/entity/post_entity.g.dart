// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostEntity _$PostEntityFromJson(Map<String, dynamic> json) => PostEntity(
      id: json['id'] as int,
      title: json['title'] as String,
      author: json['author'] as String,
      image: json['image'] as String,
      link: json['link'] as String,
      publishedAt: json['published_at'] as String,
    );

Map<String, dynamic> _$PostEntityToJson(PostEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'author': instance.author,
      'image': instance.image,
      'link': instance.link,
      'published_at': instance.publishedAt,
    };
