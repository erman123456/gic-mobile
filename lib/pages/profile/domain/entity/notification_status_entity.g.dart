// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationStatusEntity _$NotificationStatusEntityFromJson(
        Map<String, dynamic> json) =>
    NotificationStatusEntity(
      isPushNotificationOn: json['is_push_notification_on'] as bool,
    );

Map<String, dynamic> _$NotificationStatusEntityToJson(
        NotificationStatusEntity instance) =>
    <String, dynamic>{
      'is_push_notification_on': instance.isPushNotificationOn,
    };
