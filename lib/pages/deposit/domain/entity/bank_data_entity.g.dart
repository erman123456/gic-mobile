// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankDataEntity _$BankDataEntityFromJson(Map<String, dynamic> json) =>
    BankDataEntity(
      id: json['id'] as int,
      bankName: json['bank_name'] as String,
    );

Map<String, dynamic> _$BankDataEntityToJson(BankDataEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bank_name': instance.bankName,
    };
