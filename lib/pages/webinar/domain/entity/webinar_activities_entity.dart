import 'package:json_annotation/json_annotation.dart';

import 'webinar_detail_entity.dart';

part 'webinar_activities_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WebinarActivitiesEntity {
  final int id;
  final int webinarId;
  final String title;
  final String subTitle;
  final String image;
  final DateTime date;

  final List<WebinarDateEntity> webinarDates;

  WebinarActivitiesEntity({
    required this.id,
    required this.webinarId,
    required this.title,
    required this.subTitle,
    required this.image,
    required this.date,
    required this.webinarDates,
  });

  factory WebinarActivitiesEntity.fromJson(Map<String, dynamic> json) {
    return _$WebinarActivitiesEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WebinarActivitiesEntityToJson(this);
}
