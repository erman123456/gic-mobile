// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_nft_claim_all_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyNftClaimAllEntity _$MyNftClaimAllEntityFromJson(Map<String, dynamic> json) =>
    MyNftClaimAllEntity(
      totalRewards: json['total_rewards'] as num,
      totalGasFee: json['total_gas_fee'] as num,
      records: (json['records'] as List<dynamic>)
          .map((e) => ClaimRewardEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyNftClaimAllEntityToJson(
        MyNftClaimAllEntity instance) =>
    <String, dynamic>{
      'total_rewards': instance.totalRewards,
      'total_gas_fee': instance.totalGasFee,
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

ClaimRewardEntity _$ClaimRewardEntityFromJson(Map<String, dynamic> json) =>
    ClaimRewardEntity(
      myNft: MyNftEntity.fromJson(json['my_nft'] as Map<String, dynamic>),
      reward: json['reward'] as num,
      status: json['status'] as bool,
    );

Map<String, dynamic> _$ClaimRewardEntityToJson(ClaimRewardEntity instance) =>
    <String, dynamic>{
      'my_nft': instance.myNft.toJson(),
      'reward': instance.reward,
      'status': instance.status,
    };
