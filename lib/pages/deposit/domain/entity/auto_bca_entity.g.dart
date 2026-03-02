// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_bca_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AutoBcaEntity _$AutoBcaEntityFromJson(Map<String, dynamic> json) =>
    AutoBcaEntity(
      bankName: json['bank_name'] as String,
      accountNumber: json['account_number'] as String,
      accountName: json['account_name'] as String,
      depositId: json['deposit_id'] as String,
    );

Map<String, dynamic> _$AutoBcaEntityToJson(AutoBcaEntity instance) =>
    <String, dynamic>{
      'bank_name': instance.bankName,
      'account_number': instance.accountNumber,
      'account_name': instance.accountName,
      'deposit_id': instance.depositId,
    };
