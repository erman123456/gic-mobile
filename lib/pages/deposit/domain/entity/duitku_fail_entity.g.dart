// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'duitku_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DuitkuFailEntity _$DuitkuFailEntityFromJson(Map<String, dynamic> json) =>
    DuitkuFailEntity(
      amount:
          (json['amount'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$DuitkuFailEntityToJson(DuitkuFailEntity instance) =>
    <String, dynamic>{
      'amount': instance.amount,
    };
