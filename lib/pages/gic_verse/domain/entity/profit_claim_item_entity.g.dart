// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profit_claim_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfitClaimItemEntity _$ProfitClaimItemEntityFromJson(
        Map<String, dynamic> json) =>
    ProfitClaimItemEntity(
      month: json['month'] as int,
      datetimeParsed: DateTime.parse(json['datetime_parsed'] as String),
      reward: (json['reward'] as num).toDouble(),
      status: json['status'] as bool,
      iso: json['iso'] as String,
    );

Map<String, dynamic> _$ProfitClaimItemEntityToJson(
        ProfitClaimItemEntity instance) =>
    <String, dynamic>{
      'month': instance.month,
      'datetime_parsed': instance.datetimeParsed.toIso8601String(),
      'reward': instance.reward,
      'status': instance.status,
      'iso': instance.iso,
    };
