// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forex_calendar_batch_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForexCalendarBatchEntity _$ForexCalendarBatchEntityFromJson(
        Map<String, dynamic> json) =>
    ForexCalendarBatchEntity(
      date: json['date'] as String,
      title: json['title'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => ForexCalendarEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ForexCalendarBatchEntityToJson(
        ForexCalendarBatchEntity instance) =>
    <String, dynamic>{
      'title': instance.title,
      'date': instance.date,
      'data': instance.data.map((e) => e.toJson()).toList(),
    };
