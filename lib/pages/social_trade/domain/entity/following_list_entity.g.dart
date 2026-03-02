// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'following_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowingListEntity _$FollowingListEntityFromJson(Map<String, dynamic> json) =>
    FollowingListEntity(
      id: json['id'] as num,
      followType: json['follow_type'] as String,
      masterId: json['master_id'] as num,
      followerId: json['follower_id'] as num,
      masterAccountName: json['master_account_name'] as String,
      masterAccountNumber: json['master_account_number'] as String,
      masterServer: json['master_server'] as String,
      image: json['image'] as String,
      isVerified: json['is_verified'] as bool,
      smFollowMethodName: json['sm_follow_method_name'] as String,
      follower: json['follower'] as num,
      subscribeFee: json['subscribe_fee'] as num,
      profitTotal: json['profit_total'] as String,
      gain: json['gain'] as String,
      feeType: json['fee_type'] as String,
      feeValue: json['fee_value'] as String,
      lastFollowAt: DateTime.parse(json['last_follow_at'] as String),
    );

Map<String, dynamic> _$FollowingListEntityToJson(
        FollowingListEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'follow_type': instance.followType,
      'master_id': instance.masterId,
      'follower_id': instance.followerId,
      'master_account_name': instance.masterAccountName,
      'master_account_number': instance.masterAccountNumber,
      'master_server': instance.masterServer,
      'image': instance.image,
      'is_verified': instance.isVerified,
      'sm_follow_method_name': instance.smFollowMethodName,
      'follower': instance.follower,
      'subscribe_fee': instance.subscribeFee,
      'profit_total': instance.profitTotal,
      'gain': instance.gain,
      'fee_type': instance.feeType,
      'fee_value': instance.feeValue,
      'last_follow_at': instance.lastFollowAt.toIso8601String(),
    };
