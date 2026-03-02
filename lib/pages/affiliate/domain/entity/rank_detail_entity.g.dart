// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rank_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RankDetailEntity _$RankDetailEntityFromJson(Map<String, dynamic> json) =>
    RankDetailEntity(
      isRegistered: json['is_registered'] as bool,
      currentRank: json['current_rank'] as String,
      currentRankCommission: json['current_rank_commission'] as String,
      currentRankCommissionUnit: json['current_rank_commission_unit'] as String,
      currentRankImage: json['current_rank_image'] as String,
      currentTotalEquityDownline:
          (json['current_total_equity_downline'] as num).toDouble(),
      currentTotalEquityDownlineUnit:
          json['current_total_equity_downline_unit'] as String,
      currentTotalDownline: json['current_total_downline'] as int,
      currentTotalDownlineUnit: json['current_total_downline_unit'] as String,
      nextTotalEquityDownline:
          (json['next_total_equity_downline'] as num).toDouble(),
      nextTotalEquityDownlineUnit:
          json['next_total_equity_downline_unit'] as String,
      nextTotalDownline: json['next_total_downline'] as int,
      nextTotalDownlineUnit: json['next_total_downline_unit'] as String,
      nextRank: json['next_rank'] as String,
      description: json['description'] as String,
      rank: (json['rank'] as List<dynamic>)
          .map((e) => RankItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      rules: (json['rules'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RankDetailEntityToJson(RankDetailEntity instance) =>
    <String, dynamic>{
      'is_registered': instance.isRegistered,
      'current_rank': instance.currentRank,
      'current_rank_commission': instance.currentRankCommission,
      'current_rank_commission_unit': instance.currentRankCommissionUnit,
      'current_rank_image': instance.currentRankImage,
      'current_total_equity_downline': instance.currentTotalEquityDownline,
      'current_total_equity_downline_unit':
          instance.currentTotalEquityDownlineUnit,
      'current_total_downline': instance.currentTotalDownline,
      'current_total_downline_unit': instance.currentTotalDownlineUnit,
      'next_total_equity_downline': instance.nextTotalEquityDownline,
      'next_total_equity_downline_unit': instance.nextTotalEquityDownlineUnit,
      'next_total_downline': instance.nextTotalDownline,
      'next_total_downline_unit': instance.nextTotalDownlineUnit,
      'next_rank': instance.nextRank,
      'description': instance.description,
      'rank': instance.rank.map((e) => e.toJson()).toList(),
      'rules': instance.rules,
    };

RankItemEntity _$RankItemEntityFromJson(Map<String, dynamic> json) =>
    RankItemEntity(
      rank: json['rank'] as String,
      image: json['image'] as String,
      commission: json['commission'] as String,
      commissionUnit: json['commission_unit'] as String,
    );

Map<String, dynamic> _$RankItemEntityToJson(RankItemEntity instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'image': instance.image,
      'commission': instance.commission,
      'commission_unit': instance.commissionUnit,
    };
