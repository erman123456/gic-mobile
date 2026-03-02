// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activities_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivitiesEntity _$ActivitiesEntityFromJson(Map<String, dynamic> json) =>
    ActivitiesEntity(
      academyScheduleClassId: json['academy_schedule_class_id'] as int,
      academyScheduleClass: AcademyScheduleClass.fromJson(
          json['academy_schedule_class'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActivitiesEntityToJson(ActivitiesEntity instance) =>
    <String, dynamic>{
      'academy_schedule_class': instance.academyScheduleClass.toJson(),
      'academy_schedule_class_id': instance.academyScheduleClassId,
    };

AcademyScheduleClass _$AcademyScheduleClassFromJson(
        Map<String, dynamic> json) =>
    AcademyScheduleClass(
      id: json['id'] as int,
      title: json['title'] as String,
      subTitle: json['sub_title'] as String,
      date: json['date'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$AcademyScheduleClassToJson(
        AcademyScheduleClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'sub_title': instance.subTitle,
      'date': instance.date,
      'image': instance.image,
    };
