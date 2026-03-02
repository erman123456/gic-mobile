// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionEntity _$CompetitionEntityFromJson(Map<String, dynamic> json) =>
    CompetitionEntity(
      id: json['id'] as int,
      image: json['image'] as String,
      wave: json['wave'] as int,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      registrationDeadlineAt:
          DateTime.parse(json['registration_deadline_at'] as String),
      displayCurrentValue: json['display_current_value'] as int,
      displayMaxValue: json['display_max_value'] as int,
      displayDescription: json['display_description'] as String,
      haveJoined: json['have_joined'] as bool,
      hasStarted: json['has_started'] as bool,
      isCanJoin: json['is_can_join'] as bool,
      title: json['title'] as String,
      sessionName: json['session_name'] as String,
    );

Map<String, dynamic> _$CompetitionEntityToJson(CompetitionEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'wave': instance.wave,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'registration_deadline_at':
          instance.registrationDeadlineAt.toIso8601String(),
      'display_current_value': instance.displayCurrentValue,
      'display_max_value': instance.displayMaxValue,
      'display_description': instance.displayDescription,
      'have_joined': instance.haveJoined,
      'has_started': instance.hasStarted,
      'is_can_join': instance.isCanJoin,
      'title': instance.title,
      'session_name': instance.sessionName,
    };
