// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_crypto_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawCryptoEntity _$WithdrawCryptoEntityFromJson(
        Map<String, dynamic> json) =>
    WithdrawCryptoEntity(
      iso: json['iso'] as String?,
      address: json['address'] as String,
      amount: json['amount'] as num,
      smsOtp: json['sms_otp'] as String?,
      emailOtp: json['email_otp'] as String?,
    );

Map<String, dynamic> _$WithdrawCryptoEntityToJson(
        WithdrawCryptoEntity instance) =>
    <String, dynamic>{
      'iso': instance.iso,
      'address': instance.address,
      'amount': instance.amount,
      'sms_otp': instance.smsOtp,
      'email_otp': instance.emailOtp,
    };
