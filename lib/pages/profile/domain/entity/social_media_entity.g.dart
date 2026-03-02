// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_media_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommunityAndSocialMediaEntity _$CommunityAndSocialMediaEntityFromJson(
        Map<String, dynamic> json) =>
    CommunityAndSocialMediaEntity(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      description: json['description'] as String?,
      link: json['link'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$CommunityAndSocialMediaEntityToJson(
        CommunityAndSocialMediaEntity instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'description': instance.description,
      'link': instance.link,
      'image': instance.image,
    };
