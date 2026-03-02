// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_gas_fee_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimGasFeeEntity _$ClaimGasFeeEntityFromJson(Map<String, dynamic> json) =>
    ClaimGasFeeEntity(
      reward: (json['reward'] as num?)?.toDouble() ?? -1,
      amount: (json['amount'] as num).toDouble(),
      iso: json['iso'] as String,
    );

Map<String, dynamic> _$ClaimGasFeeEntityToJson(ClaimGasFeeEntity instance) =>
    <String, dynamic>{
      'reward': instance.reward,
      'amount': instance.amount,
      'iso': instance.iso,
    };
