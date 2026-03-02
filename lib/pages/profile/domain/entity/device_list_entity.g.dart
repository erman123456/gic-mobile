// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceListEntity _$DeviceListEntityFromJson(Map<String, dynamic> json) =>
    DeviceListEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => DeviceListItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DeviceListEntityToJson(DeviceListEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

DeviceListItemEntity _$DeviceListItemEntityFromJson(
        Map<String, dynamic> json) =>
    DeviceListItemEntity(
      device: json['device'] as String,
      ip: json['ip'] as String,
      location: json['location'] as String,
      loginAt: DateTime.parse(json['login_at'] as String),
    );

Map<String, dynamic> _$DeviceListItemEntityToJson(
        DeviceListItemEntity instance) =>
    <String, dynamic>{
      'device': instance.device,
      'ip': instance.ip,
      'location': instance.location,
      'login_at': instance.loginAt.toIso8601String(),
    };
