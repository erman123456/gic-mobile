// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationListEntity _$NotificationListEntityFromJson(
        Map<String, dynamic> json) =>
    NotificationListEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => NotificationEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationListEntityToJson(
        NotificationListEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };
