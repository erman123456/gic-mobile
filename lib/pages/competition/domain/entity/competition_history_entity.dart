import 'package:json_annotation/json_annotation.dart';

part 'competition_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionHistoryEntity {
  final int competitionId;
  final String seasonName;
  final int position;
  final String? accountNumber;
  final String roi;
  final DateTime startDate;
  final DateTime endDate;
  final bool isParticipate;

  CompetitionHistoryEntity({
    required this.competitionId,
    required this.seasonName,
    required this.position,
    required this.accountNumber,
    required this.roi,
    required this.startDate,
    required this.endDate,
    required this.isParticipate,
  });

  factory CompetitionHistoryEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionHistoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionHistoryEntityToJson(this);
}
