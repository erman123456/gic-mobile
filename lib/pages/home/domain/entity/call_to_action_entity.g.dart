// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_to_action_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallToActionEntity _$CallToActionEntityFromJson(Map<String, dynamic> json) =>
    CallToActionEntity(
      title: json['title'] as String,
      image: json['image'] as String,
      urlLink: json['url_link'] as String,
      isNeedLogin: json['is_need_login'] as bool,
    );

Map<String, dynamic> _$CallToActionEntityToJson(CallToActionEntity instance) =>
    <String, dynamic>{
      'title': instance.title,
      'image': instance.image,
      'url_link': instance.urlLink,
      'is_need_login': instance.isNeedLogin,
    };
