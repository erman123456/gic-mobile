// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawFailEntity _$WithdrawFailEntityFromJson(Map<String, dynamic> json) =>
    WithdrawFailEntity(
      amount:
          (json['amount'] as List<dynamic>?)?.map((e) => e as String).toList(),
      smsOtp:
          (json['sms_otp'] as List<dynamic>?)?.map((e) => e as String).toList(),
      emailOtp: (json['email_otp'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$WithdrawFailEntityToJson(WithdrawFailEntity instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'sms_otp': instance.smsOtp,
      'email_otp': instance.emailOtp,
    };
