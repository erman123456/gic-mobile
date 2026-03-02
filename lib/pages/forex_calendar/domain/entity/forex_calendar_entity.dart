import 'package:json_annotation/json_annotation.dart';

part 'forex_calendar_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ForexCalendarEntity {
  final int id;
  final String date;
  final String title;
  final String country;
  final String ticker;
  final String comment;
  final String actual;
  final String forecast;
  final String previous;
  final bool isExpired;
  final bool eventNow;

  ForexCalendarEntity({
    required this.id,
    required this.date,
    required this.title,
    required this.country,
    required this.ticker,
    required this.comment,
    required this.actual,
    required this.forecast,
    required this.previous,
    required this.isExpired,
    required this.eventNow,
  });

  factory ForexCalendarEntity.fromJson(Map<String, dynamic> json) {
    return _$ForexCalendarEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ForexCalendarEntityToJson(this);
}
