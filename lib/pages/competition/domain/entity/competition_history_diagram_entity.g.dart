// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_history_diagram_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionHistoryDiagramEntity _$CompetitionHistoryDiagramEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionHistoryDiagramEntity(
      yMin: (json['y_min'] as num).toDouble(),
      yMax: (json['y_max'] as num).toDouble(),
      xMax: (json['x_max'] as num).toDouble(),
      graphData: (json['graph_data'] as List<dynamic>)
          .map((e) => (e as num?)?.toDouble())
          .toList(),
    );

Map<String, dynamic> _$CompetitionHistoryDiagramEntityToJson(
        CompetitionHistoryDiagramEntity instance) =>
    <String, dynamic>{
      'y_min': instance.yMin,
      'y_max': instance.yMax,
      'x_max': instance.xMax,
      'graph_data': instance.graphData,
    };
