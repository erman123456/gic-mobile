// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_setting_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionSettingEntity _$CompetitionSettingEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionSettingEntity(
      id: json['id'] as int,
      title: json['title'] as String,
      image: json['image'] as String,
      wave: json['wave'] as int,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      isCanJoin: json['is_can_join'] as bool,
      haveJoined: json['have_joined'] as bool,
      hasStarted: json['has_started'] as bool,
    );

Map<String, dynamic> _$CompetitionSettingEntityToJson(
        CompetitionSettingEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'wave': instance.wave,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'is_can_join': instance.isCanJoin,
      'have_joined': instance.haveJoined,
      'has_started': instance.hasStarted,
    };
