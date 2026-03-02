// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'amount_converter_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AmountConverterEntity _$AmountConverterEntityFromJson(
        Map<String, dynamic> json) =>
    AmountConverterEntity(
      idr: json['idr'] as num,
      gict: json['gict'] as num,
      usdt: json['usdt'] as num,
    );

Map<String, dynamic> _$AmountConverterEntityToJson(
        AmountConverterEntity instance) =>
    <String, dynamic>{
      'idr': instance.idr,
      'gict': instance.gict,
      'usdt': instance.usdt,
    };
