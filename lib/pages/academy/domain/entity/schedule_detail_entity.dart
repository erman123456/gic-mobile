import 'package:gic_mobile/pages/academy/domain/entity/schedule_class_speaker_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'schedule_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ScheduleDetailEntity {
  final List<ScheduleClassSpeakerEntity>academyScheduleClassSpeaker;
  final int id;
  final String image;
  final int academyClassId;
  final String startClass;
  final String endClass;
  final String title;
  final String description;
  final String venue;
  final String date;
  final String time;
  final bool isRegistered;
  final String academyClassName;
  ScheduleDetailEntity({
    required this.academyScheduleClassSpeaker,
    required this.id,
    required this.image,
    required this.academyClassId,
    required this.startClass,
    required this.endClass,
    required this.title,
    required this.description,
    required this.venue,
    required this.date,
    required this.time,
    required this.isRegistered,
    required this.academyClassName
    });

  factory ScheduleDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$ScheduleDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ScheduleDetailEntityToJson(this);
}

