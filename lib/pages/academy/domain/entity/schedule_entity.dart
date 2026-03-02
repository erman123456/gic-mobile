import 'package:json_annotation/json_annotation.dart';

part 'schedule_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ScheduleEntity {
  final int id;
  final String startClass;
  final String title;

  ScheduleEntity({
    required this.id,
    required this.startClass,
    required this.title,
  });

  factory ScheduleEntity.fromJson(Map<String, dynamic> json) {
    return _$ScheduleEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ScheduleEntityToJson(this);
}
