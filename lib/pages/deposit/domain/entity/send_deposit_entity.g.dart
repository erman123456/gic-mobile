// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_deposit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendDepositEntity _$SendDepositEntityFromJson(Map<String, dynamic> json) =>
    SendDepositEntity(
      transferPhoto: json['transfer_photo'],
      bankId: json['bank_id'] as int?,
      accountName: json['account_name'] as String?,
      accountNumber: json['account_number'] as String?,
      amount: json['amount'] as num,
      paymentMethod: json['payment_method'] as String?,
      phoneNumber: json['phone_number'] as String?,
      toType: json['to_type'] as String,
      toValue: json['to_value'] as String,
      depositType: json['deposit_type'] as int,
      depositId: json['deposit_id'] as String?,
    );

Map<String, dynamic> _$SendDepositEntityToJson(SendDepositEntity instance) =>
    <String, dynamic>{
      'transfer_photo': instance.transferPhoto,
      'bank_id': instance.bankId,
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'amount': instance.amount,
      'payment_method': instance.paymentMethod,
      'phone_number': instance.phoneNumber,
      'to_type': instance.toType,
      'to_value': instance.toValue,
      'deposit_type': instance.depositType,
      'deposit_id': instance.depositId,
    };
