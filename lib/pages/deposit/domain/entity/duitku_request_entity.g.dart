// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'duitku_request_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DuitkuRequestEntity _$DuitkuRequestEntityFromJson(Map<String, dynamic> json) =>
    DuitkuRequestEntity(
      topUrl: json['top_url'] as String?,
      expiredPeriod: json['expired_period'] as String?,
      transactionId: json['transaction_id'] as int?,
    );

Map<String, dynamic> _$DuitkuRequestEntityToJson(
        DuitkuRequestEntity instance) =>
    <String, dynamic>{
      'top_url': instance.topUrl,
      'expired_period': instance.expiredPeriod,
      'transaction_id': instance.transactionId,
    };
