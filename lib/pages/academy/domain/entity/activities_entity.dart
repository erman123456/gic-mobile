import 'package:json_annotation/json_annotation.dart';

part 'activities_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ActivitiesEntity {
  final AcademyScheduleClass academyScheduleClass;
  final int academyScheduleClassId;

  ActivitiesEntity({
    required this.academyScheduleClassId,
    required this.academyScheduleClass,
  });

  factory ActivitiesEntity.fromJson(Map<String, dynamic> json) {
    return _$ActivitiesEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ActivitiesEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AcademyScheduleClass {
  final int id;
  final String title;
  final String subTitle;
  final String date;
  final String image;

  AcademyScheduleClass({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.date,
    required this.image,
  });

  factory AcademyScheduleClass.fromJson(Map<String, dynamic> json) {
    return _$AcademyScheduleClassFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AcademyScheduleClassToJson(this);
}
