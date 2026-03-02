// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'popup_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PopUpEntity _$PopUpEntityFromJson(Map<String, dynamic> json) => PopUpEntity(
      id: json['id'] as int,
      image: json['image'] as String,
      bannerImage: json['banner_image'] as String,
      isWebview: json['is_webview'] as bool,
      webviewUrl: json['webview_url'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$PopUpEntityToJson(PopUpEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'banner_image': instance.bannerImage,
      'is_webview': instance.isWebview,
      'webview_url': instance.webviewUrl,
      'title': instance.title,
      'description': instance.description,
    };
