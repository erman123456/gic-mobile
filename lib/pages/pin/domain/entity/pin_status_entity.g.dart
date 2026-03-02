// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pin_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PinStatusEntity _$PinStatusEntityFromJson(Map<String, dynamic> json) =>
    PinStatusEntity(
      isPinActive: JsonUtils.boolFromInt(json['is_pin_active'] as int),
    );

Map<String, dynamic> _$PinStatusEntityToJson(PinStatusEntity instance) =>
    <String, dynamic>{
      'is_pin_active': JsonUtils.boolToInt(instance.isPinActive),
    };
