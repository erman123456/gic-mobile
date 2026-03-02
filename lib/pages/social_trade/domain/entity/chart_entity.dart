import 'package:json_annotation/json_annotation.dart';

part 'chart_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ChartEntity {
  final num max;
  final List<ChartData> chartData;

  ChartEntity({
    required this.max,
    required this.chartData,
  });

  factory ChartEntity.fromJson(Map<String, dynamic> json) {
    return _$ChartEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChartEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ChartData {
  final String label;
  final num gain;

  ChartData({
    required this.label,
    required this.gain,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return _$ChartDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChartDataToJson(this);
}
