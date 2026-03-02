// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankDataEntity _$BankDataEntityFromJson(Map<String, dynamic> json) =>
    BankDataEntity(
      id: json['id'] as int,
      accountNumber: json['account_number'] as String,
      accountName: json['account_name'] as String,
      bankCity: json['bank_city'] as String? ?? '',
      bank: BankEntity.fromJson(json['bank'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BankDataEntityToJson(BankDataEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_number': instance.accountNumber,
      'account_name': instance.accountName,
      'bank_city': instance.bankCity,
      'bank': instance.bank.toJson(),
    };

BankEntity _$BankEntityFromJson(Map<String, dynamic> json) => BankEntity(
      id: json['id'] as int,
      bankName: json['bank_name'] as String,
    );

Map<String, dynamic> _$BankEntityToJson(BankEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bank_name': instance.bankName,
    };
