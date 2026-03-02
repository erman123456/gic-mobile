// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduleDetailEntity _$ScheduleDetailEntityFromJson(
        Map<String, dynamic> json) =>
    ScheduleDetailEntity(
      academyScheduleClassSpeaker: (json['academy_schedule_class_speaker']
              as List<dynamic>)
          .map((e) =>
              ScheduleClassSpeakerEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      id: json['id'] as int,
      image: json['image'] as String,
      academyClassId: json['academy_class_id'] as int,
      startClass: json['start_class'] as String,
      endClass: json['end_class'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      venue: json['venue'] as String,
      date: json['date'] as String,
      time: json['time'] as String,
      isRegistered: json['is_registered'] as bool,
      academyClassName: json['academy_class_name'] as String,
    );

Map<String, dynamic> _$ScheduleDetailEntityToJson(
        ScheduleDetailEntity instance) =>
    <String, dynamic>{
      'academy_schedule_class_speaker':
          instance.academyScheduleClassSpeaker.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'image': instance.image,
      'academy_class_id': instance.academyClassId,
      'start_class': instance.startClass,
      'end_class': instance.endClass,
      'title': instance.title,
      'description': instance.description,
      'venue': instance.venue,
      'date': instance.date,
      'time': instance.time,
      'is_registered': instance.isRegistered,
      'academy_class_name': instance.academyClassName,
    };
