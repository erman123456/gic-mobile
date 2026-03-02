// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_request_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawRequestEntity _$WithdrawRequestEntityFromJson(
        Map<String, dynamic> json) =>
    WithdrawRequestEntity(
      bankName: json['bank_name'] as String,
      bankBranch: json['bank_branch'] as String,
      bankAccountName: json['bank_account_name'] as String,
      bankAccountNumber: json['bank_account_number'] as String,
      amount: json['amount'] as num,
      smsOtp: json['sms_otp'] as String?,
      emailOtp: json['email_otp'] as String?,
    );

Map<String, dynamic> _$WithdrawRequestEntityToJson(
        WithdrawRequestEntity instance) =>
    <String, dynamic>{
      'bank_name': instance.bankName,
      'bank_branch': instance.bankBranch,
      'bank_account_name': instance.bankAccountName,
      'bank_account_number': instance.bankAccountNumber,
      'amount': instance.amount,
      'sms_otp': instance.smsOtp,
      'email_otp': instance.emailOtp,
    };
