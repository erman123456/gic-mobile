// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_iso_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoIsoEntity _$CryptoIsoEntityFromJson(Map<String, dynamic> json) =>
    CryptoIsoEntity(
      id: json['id'] as int,
      iso: json['iso'] as String,
      name: json['name'] as String,
      subtitle: json['subtitle'] as String,
      leading: json['leading'] as String,
    );

Map<String, dynamic> _$CryptoIsoEntityToJson(CryptoIsoEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'iso': instance.iso,
      'name': instance.name,
      'subtitle': instance.subtitle,
      'leading': instance.leading,
    };
