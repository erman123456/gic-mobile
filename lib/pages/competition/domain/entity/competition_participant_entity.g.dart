// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_participant_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionParticipantEntity _$CompetitionParticipantEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionParticipantEntity(
      nickname: json['nickname'] as String,
      profileImage: json['profile_image'] as String,
      joinEquity: (json['join_equity'] as num).toDouble(),
      finalJoinEquity: json['final_join_equity'] as String,
      accountNumber: json['account_number'] as int,
      competitionTradeAccount: CompetitionTradeAccountEntity.fromJson(
          json['competition_trade_account'] as Map<String, dynamic>),
      competitionCategory: json['competition_category'] == null
          ? null
          : CompetitionCategoryEntity.fromJson(
              json['competition_category'] as Map<String, dynamic>),
      roi: (json['roi'] as num).toDouble(),
      finalRoi: json['final_roi'] as String,
      position: json['position'] as int? ?? -1,
      isCanReset: json['is_can_reset'] as bool,
    );

Map<String, dynamic> _$CompetitionParticipantEntityToJson(
        CompetitionParticipantEntity instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'profile_image': instance.profileImage,
      'join_equity': instance.joinEquity,
      'final_join_equity': instance.finalJoinEquity,
      'account_number': instance.accountNumber,
      'competition_trade_account': instance.competitionTradeAccount.toJson(),
      'competition_category': instance.competitionCategory?.toJson(),
      'roi': instance.roi,
      'final_roi': instance.finalRoi,
      'is_can_reset': instance.isCanReset,
      'position': instance.position,
    };
