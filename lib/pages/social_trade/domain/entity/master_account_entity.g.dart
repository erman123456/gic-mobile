// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterAccountEntity _$MasterAccountEntityFromJson(Map<String, dynamic> json) =>
    MasterAccountEntity(
      id: json['id'] as int,
      accountName: json['account_name'] as String,
      accountNumber: json['account_number'] as String,
      smServerId: json['sm_server_id'] as int,
      smPlatformId: json['sm_platform_id'] as int,
      status: json['status'] as int,
      accountType: json['account_type'] as int,
      photo: json['photo'] as String?,
      type: json['type'] as String,
      image: json['image'] as String,
      follower: json['follower'] as int,
      smServer: ItemEntity.fromJson(json['sm_server'] as Map<String, dynamic>),
      smPlatform:
          ItemEntity.fromJson(json['sm_platform'] as Map<String, dynamic>),
      rejectMsg: json['reject_msg'] as String? ?? '',
    );

Map<String, dynamic> _$MasterAccountEntityToJson(
        MasterAccountEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'sm_server_id': instance.smServerId,
      'sm_platform_id': instance.smPlatformId,
      'status': instance.status,
      'account_type': instance.accountType,
      'photo': instance.photo,
      'type': instance.type,
      'image': instance.image,
      'follower': instance.follower,
      'sm_server': instance.smServer.toJson(),
      'sm_platform': instance.smPlatform.toJson(),
      'reject_msg': instance.rejectMsg,
    };
