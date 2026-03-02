// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_banner_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoBannerDetailEntity _$PromoBannerDetailEntityFromJson(
        Map<String, dynamic> json) =>
    PromoBannerDetailEntity(
      imagePath: json['image_path'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$PromoBannerDetailEntityToJson(
        PromoBannerDetailEntity instance) =>
    <String, dynamic>{
      'image_path': instance.imagePath,
      'title': instance.title,
      'description': instance.description,
    };
