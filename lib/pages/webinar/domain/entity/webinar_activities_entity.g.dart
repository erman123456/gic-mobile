// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webinar_activities_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebinarActivitiesEntity _$WebinarActivitiesEntityFromJson(
        Map<String, dynamic> json) =>
    WebinarActivitiesEntity(
      id: json['id'] as int,
      webinarId: json['webinar_id'] as int,
      title: json['title'] as String,
      subTitle: json['sub_title'] as String,
      image: json['image'] as String,
      date: DateTime.parse(json['date'] as String),
      webinarDates: (json['webinar_dates'] as List<dynamic>)
          .map((e) => WebinarDateEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WebinarActivitiesEntityToJson(
        WebinarActivitiesEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'webinar_id': instance.webinarId,
      'title': instance.title,
      'sub_title': instance.subTitle,
      'image': instance.image,
      'date': instance.date.toIso8601String(),
      'webinar_dates': instance.webinarDates.map((e) => e.toJson()).toList(),
    };
