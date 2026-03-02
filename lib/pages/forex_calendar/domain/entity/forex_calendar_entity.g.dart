// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forex_calendar_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForexCalendarEntity _$ForexCalendarEntityFromJson(Map<String, dynamic> json) =>
    ForexCalendarEntity(
      id: json['id'] as int,
      date: json['date'] as String,
      title: json['title'] as String,
      country: json['country'] as String,
      ticker: json['ticker'] as String,
      comment: json['comment'] as String,
      actual: json['actual'] as String,
      forecast: json['forecast'] as String,
      previous: json['previous'] as String,
      isExpired: json['is_expired'] as bool,
      eventNow: json['event_now'] as bool,
    );

Map<String, dynamic> _$ForexCalendarEntityToJson(
        ForexCalendarEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'title': instance.title,
      'country': instance.country,
      'ticker': instance.ticker,
      'comment': instance.comment,
      'actual': instance.actual,
      'forecast': instance.forecast,
      'previous': instance.previous,
      'is_expired': instance.isExpired,
      'event_now': instance.eventNow,
    };
