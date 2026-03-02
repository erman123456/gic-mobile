// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentMethodEntity _$PaymentMethodEntityFromJson(Map<String, dynamic> json) =>
    PaymentMethodEntity(
      code: json['code'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$PaymentMethodEntityToJson(
        PaymentMethodEntity instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
    };
