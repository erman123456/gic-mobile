// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SlideItemEntity _$SlideItemEntityFromJson(Map<String, dynamic> json) =>
    SlideItemEntity(
      title: json['title'] as String,
      body: json['body'] as String,
      englishTitle: json['english_title'] as String,
      englishBody: json['english_body'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$SlideItemEntityToJson(SlideItemEntity instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'english_title': instance.englishTitle,
      'english_body': instance.englishBody,
      'image': instance.image,
    };
