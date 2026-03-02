// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_options_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListOptionsEntity _$ListOptionsEntityFromJson(Map<String, dynamic> json) =>
    ListOptionsEntity(
      manual: (json['manual'] as List<dynamic>)
          .map((e) => BankListEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      auto: (json['auto'] as List<dynamic>)
          .map((e) => BankListEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListOptionsEntityToJson(ListOptionsEntity instance) =>
    <String, dynamic>{
      'manual': instance.manual.map((e) => e.toJson()).toList(),
      'auto': instance.auto.map((e) => e.toJson()).toList(),
    };

BankListEntity _$BankListEntityFromJson(Map<String, dynamic> json) =>
    BankListEntity(
      id: json['id'] as int,
      code: json['code'] as String,
      name: json['name'] as String,
      depositType: json['deposit_type'] as int,
      icon: json['icon'] as String,
      info: json['info'] as String,
      description: json['description'] as String,
      subIcon: json['sub_icon'] as String,
      bankInfo: json['bank_info'] == null
          ? null
          : BankInfoEntity.fromJson(json['bank_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BankListEntityToJson(BankListEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'deposit_type': instance.depositType,
      'icon': instance.icon,
      'info': instance.info,
      'description': instance.description,
      'sub_icon': instance.subIcon,
      'bank_info': instance.bankInfo?.toJson(),
    };

BankInfoEntity _$BankInfoEntityFromJson(Map<String, dynamic> json) =>
    BankInfoEntity(
      bankName: json['bank_name'] as String,
      bankAccountNumber: json['bank_account_number'] as String,
      bankAccountName: json['bank_account_name'] as String,
      depositId: json['deposit_id'] as String?,
    );

Map<String, dynamic> _$BankInfoEntityToJson(BankInfoEntity instance) =>
    <String, dynamic>{
      'bank_name': instance.bankName,
      'bank_account_number': instance.bankAccountNumber,
      'bank_account_name': instance.bankAccountName,
      'deposit_id': instance.depositId,
    };
