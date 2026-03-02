// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_fee_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowFeeEntity _$FollowFeeEntityFromJson(Map<String, dynamic> json) =>
    FollowFeeEntity(
      followFee: json['follow_fee'] as num,
      vpsFee: json['vps_fee'] as num,
      total: json['total'] as num,
    );

Map<String, dynamic> _$FollowFeeEntityToJson(FollowFeeEntity instance) =>
    <String, dynamic>{
      'follow_fee': instance.followFee,
      'vps_fee': instance.vpsFee,
      'total': instance.total,
    };
