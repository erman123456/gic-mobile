// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webinar_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebinarDetailEntity _$WebinarDetailEntityFromJson(Map<String, dynamic> json) =>
    WebinarDetailEntity(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      venue: json['venue'] as String,
      isRegistered: json['is_registered'] as bool,
      isExpired: json['is_expired'] as bool,
      webinarSpeakers: (json['webinar_speakers'] as List<dynamic>)
          .map((e) => WebinarSpeakerEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      webinarDates: (json['webinar_dates'] as List<dynamic>)
          .map((e) => WebinarDateEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WebinarDetailEntityToJson(
        WebinarDetailEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'venue': instance.venue,
      'is_registered': instance.isRegistered,
      'is_expired': instance.isExpired,
      'webinar_speakers':
          instance.webinarSpeakers.map((e) => e.toJson()).toList(),
      'webinar_dates': instance.webinarDates.map((e) => e.toJson()).toList(),
    };

WebinarSpeakerEntity _$WebinarSpeakerEntityFromJson(
        Map<String, dynamic> json) =>
    WebinarSpeakerEntity(
      webinarId: json['webinar_id'] as int,
      name: json['name'] as String,
      position: json['position'] as String,
    );

Map<String, dynamic> _$WebinarSpeakerEntityToJson(
        WebinarSpeakerEntity instance) =>
    <String, dynamic>{
      'webinar_id': instance.webinarId,
      'name': instance.name,
      'position': instance.position,
    };

WebinarDateEntity _$WebinarDateEntityFromJson(Map<String, dynamic> json) =>
    WebinarDateEntity(
      webinarId: json['webinar_id'] as int,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
    );

Map<String, dynamic> _$WebinarDateEntityToJson(WebinarDateEntity instance) =>
    <String, dynamic>{
      'webinar_id': instance.webinarId,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
    };
