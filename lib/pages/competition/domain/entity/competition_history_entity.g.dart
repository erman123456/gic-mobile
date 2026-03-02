// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionHistoryEntity _$CompetitionHistoryEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionHistoryEntity(
      competitionId: json['competition_id'] as int,
      seasonName: json['season_name'] as String,
      position: json['position'] as int,
      accountNumber: json['account_number'] as String?,
      roi: json['roi'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      isParticipate: json['is_participate'] as bool,
    );

Map<String, dynamic> _$CompetitionHistoryEntityToJson(
        CompetitionHistoryEntity instance) =>
    <String, dynamic>{
      'competition_id': instance.competitionId,
      'season_name': instance.seasonName,
      'position': instance.position,
      'account_number': instance.accountNumber,
      'roi': instance.roi,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'is_participate': instance.isParticipate,
    };
