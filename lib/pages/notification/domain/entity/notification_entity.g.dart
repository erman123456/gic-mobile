// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationEntity _$NotificationEntityFromJson(Map<String, dynamic> json) =>
    NotificationEntity(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
      htmlBody: json['html_body'] as String? ?? '',
      image: json['image'] as String,
      icon: json['icon'] as String?,
      mobileAppRoute: json['mobile_app_route'] as String?,
      mobileAppRouteData:
          json['mobile_app_route_data'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
      isRead: json['is_read'] as bool,
    );

Map<String, dynamic> _$NotificationEntityToJson(NotificationEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'html_body': instance.htmlBody,
      'image': instance.image,
      'icon': instance.icon,
      'mobile_app_route': instance.mobileAppRoute,
      'mobile_app_route_data': instance.mobileAppRouteData,
      'created_at': instance.createdAt.toIso8601String(),
      'is_read': instance.isRead,
    };
