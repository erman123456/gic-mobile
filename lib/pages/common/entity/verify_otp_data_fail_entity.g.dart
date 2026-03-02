// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_otp_data_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpDataFailEntity _$VerifyOtpDataFailEntityFromJson(
        Map<String, dynamic> json) =>
    VerifyOtpDataFailEntity(
      smsOtpCode: (json['sms_otp_code'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      emailOtpCode: (json['email_otp_code'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      reason:
          (json['reason'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$VerifyOtpDataFailEntityToJson(
        VerifyOtpDataFailEntity instance) =>
    <String, dynamic>{
      'sms_otp_code': instance.smsOtpCode,
      'email_otp_code': instance.emailOtpCode,
      'reason': instance.reason,
    };
