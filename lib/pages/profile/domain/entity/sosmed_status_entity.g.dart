// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sosmed_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SosmedStatusEntity _$SosmedStatusEntityFromJson(Map<String, dynamic> json) =>
    SosmedStatusEntity(
      google: StatusEntity.fromJson(json['google'] as Map<String, dynamic>),
      facebook: StatusEntity.fromJson(json['facebook'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SosmedStatusEntityToJson(SosmedStatusEntity instance) =>
    <String, dynamic>{
      'google': instance.google.toJson(),
      'facebook': instance.facebook.toJson(),
    };

StatusEntity _$StatusEntityFromJson(Map<String, dynamic> json) => StatusEntity(
      status: json['status'] as bool,
      providerId: json['provider_id'] as int,
    );

Map<String, dynamic> _$StatusEntityToJson(StatusEntity instance) =>
    <String, dynamic>{
      'status': instance.status,
      'provider_id': instance.providerId,
    };
