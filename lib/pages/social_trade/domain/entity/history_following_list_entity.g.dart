// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_following_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HistoryFollowingListEntity _$HistoryFollowingListEntityFromJson(
        Map<String, dynamic> json) =>
    HistoryFollowingListEntity(
      id: json['id'] as int,
      smFollowFeeTypeId: json['sm_follow_fee_type_id'] as int,
      lastFollowAt: DateTime.parse(json['last_follow_at'] as String),
      smFollowMethodId: json['sm_follow_method_id'] as int,
      followType: json['follow_type'] as String,
      isPsOn: json['is_ps_on'] as bool,
      masterId: json['master_id'] as int,
      followerId: json['follower_id'] as int,
      masterAccountName: json['master_account_name'] as String,
      masterAccountNumber: json['master_account_number'] as String,
      masterServer: json['master_server'] as String,
      followerServerId: json['follower_server_id'] as int,
      followerAccountNumber: json['follower_account_number'] as String,
      followerPlatformId: json['follower_platform_id'] as int,
      followerPlatformName: json['follower_platform_name'] as String,
      image: json['image'] as String,
      isVerified: json['is_verified'] as bool,
      subscribeFee: json['subscribe_fee'] as num,
      profitTotal: json['profit_total'] as String,
      smFollowMethodName: json['sm_follow_method_name'] as String,
      follower: json['follower'] as int,
      gain: json['gain'] as String,
      feeType: json['fee_type'] as String,
      feeValue: json['fee_value'] as String,
    );

Map<String, dynamic> _$HistoryFollowingListEntityToJson(
        HistoryFollowingListEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sm_follow_fee_type_id': instance.smFollowFeeTypeId,
      'last_follow_at': instance.lastFollowAt.toIso8601String(),
      'sm_follow_method_id': instance.smFollowMethodId,
      'follow_type': instance.followType,
      'is_ps_on': instance.isPsOn,
      'master_id': instance.masterId,
      'follower_id': instance.followerId,
      'master_account_name': instance.masterAccountName,
      'master_account_number': instance.masterAccountNumber,
      'master_server': instance.masterServer,
      'follower_server_id': instance.followerServerId,
      'follower_account_number': instance.followerAccountNumber,
      'follower_platform_id': instance.followerPlatformId,
      'follower_platform_name': instance.followerPlatformName,
      'image': instance.image,
      'is_verified': instance.isVerified,
      'subscribe_fee': instance.subscribeFee,
      'profit_total': instance.profitTotal,
      'sm_follow_method_name': instance.smFollowMethodName,
      'follower': instance.follower,
      'gain': instance.gain,
      'fee_type': instance.feeType,
      'fee_value': instance.feeValue,
    };
