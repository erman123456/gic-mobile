// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trait_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TraitEntity _$TraitEntityFromJson(Map<String, dynamic> json) => TraitEntity(
      traitType: json['trait_type'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$TraitEntityToJson(TraitEntity instance) =>
    <String, dynamic>{
      'trait_type': instance.traitType,
      'value': instance.value,
    };
