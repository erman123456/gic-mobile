// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bridge_member_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BridgeMemberInfoEntity _$BridgeMemberInfoEntityFromJson(
        Map<String, dynamic> json) =>
    BridgeMemberInfoEntity(
      id: json['id'] as int,
      email: json['email'] as String,
      balance: json['balance'] as num,
    );

Map<String, dynamic> _$BridgeMemberInfoEntityToJson(
        BridgeMemberInfoEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'balance': instance.balance,
    };
