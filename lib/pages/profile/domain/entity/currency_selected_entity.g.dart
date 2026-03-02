// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_selected_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrencySelectedEntity _$CurrencySelectedEntityFromJson(
        Map<String, dynamic> json) =>
    CurrencySelectedEntity(
      id: json['id'] as int,
      iso: json['iso'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$CurrencySelectedEntityToJson(
        CurrencySelectedEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'iso': instance.iso,
      'name': instance.name,
    };
