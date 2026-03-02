// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_accounts_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAccountsListEntity _$GetAccountsListEntityFromJson(
        Map<String, dynamic> json) =>
    GetAccountsListEntity(
      accountNumber: json['account_number'] as int,
      accountType: json['account_type'] as String,
      balance: json['balance'] as num,
      equity: json['equity'] as num,
      typeId: json['type_id'] as int,
      image: json['image'] as String,
    );

Map<String, dynamic> _$GetAccountsListEntityToJson(
        GetAccountsListEntity instance) =>
    <String, dynamic>{
      'account_number': instance.accountNumber,
      'account_type': instance.accountType,
      'balance': instance.balance,
      'equity': instance.equity,
      'type_id': instance.typeId,
      'image': instance.image,
    };
