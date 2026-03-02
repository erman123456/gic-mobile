// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_route_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationRouteEntity _$NotificationRouteEntityFromJson(
        Map<String, dynamic> json) =>
    NotificationRouteEntity(
      route: json['route'] as String?,
      id: json['id'] as String?,
      arg: JsonUtils.stringToJson(json['arg'] as String?),
    );

Map<String, dynamic> _$NotificationRouteEntityToJson(
        NotificationRouteEntity instance) =>
    <String, dynamic>{
      'route': instance.route,
      'id': instance.id,
      'arg': JsonUtils.jsonToString(instance.arg),
    };
