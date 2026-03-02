import 'package:json_annotation/json_annotation.dart';

part 'schedule_class_speaker_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ScheduleClassSpeakerEntity {
  final String name;
  final String position;

  ScheduleClassSpeakerEntity({
    required this.name,
    required this.position,
  });

  factory ScheduleClassSpeakerEntity.fromJson(Map<String, dynamic> json) {
    return _$ScheduleClassSpeakerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ScheduleClassSpeakerEntityToJson(this);
}
