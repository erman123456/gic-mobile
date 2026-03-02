import 'package:json_annotation/json_annotation.dart';

import 'forex_calendar_entity.dart';

part 'forex_calendar_batch_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ForexCalendarBatchEntity {
  final String title;
  final String date;
  final List<ForexCalendarEntity> data;


  ForexCalendarBatchEntity({
    required this.date,
    required this.title,
    required this.data,
  });

  factory ForexCalendarBatchEntity.fromJson(Map<String, dynamic> json) {
    return _$ForexCalendarBatchEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ForexCalendarBatchEntityToJson(this);
}
