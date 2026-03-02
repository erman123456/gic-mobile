// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_area_code_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhoneAreaCodeEntity _$PhoneAreaCodeEntityFromJson(Map<String, dynamic> json) =>
    PhoneAreaCodeEntity(
      name: json['name'] as String,
      flag: json['flag'] as String,
      code: json['code'] as String,
      dialCode: json['dial_code'] as String,
    );

Map<String, dynamic> _$PhoneAreaCodeEntityToJson(
        PhoneAreaCodeEntity instance) =>
    <String, dynamic>{
      'name': instance.name,
      'flag': instance.flag,
      'code': instance.code,
      'dial_code': instance.dialCode,
    };
