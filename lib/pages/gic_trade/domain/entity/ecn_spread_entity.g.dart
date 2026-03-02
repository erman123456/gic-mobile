// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ecn_spread_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EcnSpreadEntity _$EcnSpreadEntityFromJson(Map<String, dynamic> json) =>
    EcnSpreadEntity(
      description: json['description'] as String,
      minSpreadValue: json['min_spread_value'] as String,
    );

Map<String, dynamic> _$EcnSpreadEntityToJson(EcnSpreadEntity instance) =>
    <String, dynamic>{
      'description': instance.description,
      'min_spread_value': instance.minSpreadValue,
    };
