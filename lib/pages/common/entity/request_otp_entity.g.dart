// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_otp_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestOtpEntity _$RequestOtpEntityFromJson(Map<String, dynamic> json) =>
    RequestOtpEntity(
      expirationTime: json['expiration_time'] as int,
      unit: json['unit'] as String,
    );

Map<String, dynamic> _$RequestOtpEntityToJson(RequestOtpEntity instance) =>
    <String, dynamic>{
      'expiration_time': instance.expirationTime,
      'unit': instance.unit,
    };
