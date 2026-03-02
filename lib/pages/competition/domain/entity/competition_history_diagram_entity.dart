import 'package:json_annotation/json_annotation.dart';

part 'competition_history_diagram_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionHistoryDiagramEntity {
  final double yMin;
  final double yMax;
  final double xMax;
  final List<double?> graphData;

  CompetitionHistoryDiagramEntity({
    required this.yMin,
    required this.yMax,
    required this.xMax,
    required this.graphData,
  });

  factory CompetitionHistoryDiagramEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionHistoryDiagramEntityFromJson(json);
  }

  Map<String, dynamic> toJson() =>
      _$CompetitionHistoryDiagramEntityToJson(this);
}
