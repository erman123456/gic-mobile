// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_banner_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PromoBannerEntity _$PromoBannerEntityFromJson(Map<String, dynamic> json) =>
    PromoBannerEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => PromoBannerItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PromoBannerEntityToJson(PromoBannerEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

PromoBannerItem _$PromoBannerItemFromJson(Map<String, dynamic> json) =>
    PromoBannerItem(
      id: json['id'] as int,
      title: json['title'] as String,
      imagePath: json['image_path'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$PromoBannerItemToJson(PromoBannerItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image_path': instance.imagePath,
      'description': instance.description,
    };
