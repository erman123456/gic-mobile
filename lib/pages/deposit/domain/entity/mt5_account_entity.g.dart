// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mt5_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Mt5AccountEntity _$Mt5AccountEntityFromJson(Map<String, dynamic> json) =>
    Mt5AccountEntity(
      balance: json['balance'] as num,
      loginNumber: json['login_number'] as String,
    );

Map<String, dynamic> _$Mt5AccountEntityToJson(Mt5AccountEntity instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'login_number': instance.loginNumber,
    };
