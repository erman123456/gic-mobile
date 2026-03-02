import 'package:json_annotation/json_annotation.dart';

part 'month_selection_entity.g.dart';


@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MonthSelectionEntity {
  @JsonKey(defaultValue: -1)
  final int id;
  final String month;
  final String year;
  final String name;

  MonthSelectionEntity({
    required this.id,
    required this.month,
    required this.year,
    required this.name,
  });

  factory MonthSelectionEntity.fromJson(Map<String, dynamic> json) {
    return _$MonthSelectionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MonthSelectionEntityToJson(this);
}
