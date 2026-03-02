// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_selection_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrencySelectionEntity _$CurrencySelectionEntityFromJson(
        Map<String, dynamic> json) =>
    CurrencySelectionEntity(
      id: json['id'] as int,
      iso: json['iso'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$CurrencySelectionEntityToJson(
        CurrencySelectionEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'iso': instance.iso,
      'name': instance.name,
    };
