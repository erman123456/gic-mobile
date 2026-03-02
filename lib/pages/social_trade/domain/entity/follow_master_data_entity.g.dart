// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_master_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowMasterDataEntity _$FollowMasterDataEntityFromJson(
        Map<String, dynamic> json) =>
    FollowMasterDataEntity(
      platformId: json['platform_id'] as num,
      serverId: json['server_id'] as num,
      accountNumber: json['account_number'] as num,
      accountPassword: json['account_password'] as String,
      followMethodId: json['follow_method_id'] as num,
      followType: json['follow_type'] as String,
      masterId: json['master_id'] as num,
      lotPrice: json['lot_price'] as num?,
      lotSize: json['lot_size'] as num?,
      followMultiplier: json['follow_multiplier'] as num?,
    );

Map<String, dynamic> _$FollowMasterDataEntityToJson(
        FollowMasterDataEntity instance) =>
    <String, dynamic>{
      'platform_id': instance.platformId,
      'server_id': instance.serverId,
      'account_number': instance.accountNumber,
      'account_password': instance.accountPassword,
      'follow_method_id': instance.followMethodId,
      'follow_type': instance.followType,
      'master_id': instance.masterId,
      'lot_price': instance.lotPrice,
      'lot_size': instance.lotSize,
      'follow_multiplier': instance.followMultiplier,
    };
