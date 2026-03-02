// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_follow_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatusFollowEntity _$StatusFollowEntityFromJson(Map<String, dynamic> json) =>
    StatusFollowEntity(
      statusId: $enumDecode(_$FollowStatusEnumMap, json['status_id']),
      status: json['status'] as String,
      followerAccountId: json['follower_account_id'] as int?,
      followerServerId: json['follower_server_id'] as int?,
      masterAccountName: json['master_account_name'] as String?,
      masterServerId: json['master_server_id'] as int?,
      image: json['image'] as String?,
      isVerified: json['is_verified'] as bool?,
      lotSize: (json['lot_size'] as num?)?.toDouble(),
      lotPrice: (json['lot_price'] as num?)?.toDouble(),
      followMultiplier: (json['follow_multiplier'] as num?)?.toDouble(),
      followType: json['follow_type'] as String?,
      followMethodId: json['follow_method_id'] as int?,
    );

Map<String, dynamic> _$StatusFollowEntityToJson(StatusFollowEntity instance) =>
    <String, dynamic>{
      'status_id': _$FollowStatusEnumMap[instance.statusId]!,
      'status': instance.status,
      'follower_account_id': instance.followerAccountId,
      'follower_server_id': instance.followerServerId,
      'master_account_name': instance.masterAccountName,
      'master_server_id': instance.masterServerId,
      'image': instance.image,
      'is_verified': instance.isVerified,
      'lot_size': instance.lotSize,
      'lot_price': instance.lotPrice,
      'follow_multiplier': instance.followMultiplier,
      'follow_type': instance.followType,
      'follow_method_id': instance.followMethodId,
    };

const _$FollowStatusEnumMap = {
  FollowStatus.notFollowing: 0,
  FollowStatus.onProcess: 2,
  FollowStatus.following: 1,
};
