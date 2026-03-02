// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follower_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowerListEntity _$FollowerListEntityFromJson(Map<String, dynamic> json) =>
    FollowerListEntity(
      id: json['id'] as int,
      followType: json['follow_type'] as String,
      masterId: json['master_id'] as int,
      followerId: json['follower_id'] as int,
      image: json['image'] as String,
      smFollowMethodName: json['sm_follow_method_name'] as String,
      masterAccountName: json['master_account_name'] as String,
      subscribeFee: json['subscribe_fee'] as num,
      lastFollowDate: DateTime.parse(json['last_follow_date'] as String),
      followerEmail: json['follower_email'] as String,
      subscribeType: json['subscribe_type'] as String,
      subscribeAmount: json['subscribe_amount'] as String,
    );

Map<String, dynamic> _$FollowerListEntityToJson(FollowerListEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'follow_type': instance.followType,
      'master_id': instance.masterId,
      'follower_id': instance.followerId,
      'image': instance.image,
      'sm_follow_method_name': instance.smFollowMethodName,
      'master_account_name': instance.masterAccountName,
      'subscribe_fee': instance.subscribeFee,
      'last_follow_date': instance.lastFollowDate.toIso8601String(),
      'follower_email': instance.followerEmail,
      'subscribe_type': instance.subscribeType,
      'subscribe_amount': instance.subscribeAmount,
    };
