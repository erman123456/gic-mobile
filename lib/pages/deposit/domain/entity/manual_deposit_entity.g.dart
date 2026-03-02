// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manual_deposit_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ManualDepositEntity _$ManualDepositEntityFromJson(Map<String, dynamic> json) =>
    ManualDepositEntity(
      transferPhotoUri: json['transfer_photo_uri'] as String,
      bankId: json['bank_id'] as int,
      accountName: json['account_name'] as String,
      accountNumber: json['account_number'] as String,
      amount: json['amount'] as num,
    );

Map<String, dynamic> _$ManualDepositEntityToJson(
        ManualDepositEntity instance) =>
    <String, dynamic>{
      'transfer_photo_uri': instance.transferPhotoUri,
      'bank_id': instance.bankId,
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'amount': instance.amount,
    };
