// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_reset_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionResetInfoEntity _$CompetitionResetInfoEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionResetInfoEntity(
      joinEquity: (json['join_equity'] as num).toDouble(),
      currentEquity: (json['current_equity'] as num).toDouble(),
      minimumEquity: (json['minimum_equity'] as num).toDouble(),
    );

Map<String, dynamic> _$CompetitionResetInfoEntityToJson(
        CompetitionResetInfoEntity instance) =>
    <String, dynamic>{
      'join_equity': instance.joinEquity,
      'current_equity': instance.currentEquity,
      'minimum_equity': instance.minimumEquity,
    };
