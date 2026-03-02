// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_fee_notification_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeFeeNotificationEntity _$ChangeFeeNotificationEntityFromJson(
        Map<String, dynamic> json) =>
    ChangeFeeNotificationEntity(
      providerName: json['provider_name'] as String,
      subscribeFee: json['subscribe_fee'] as num,
      hasRespond: json['has_respond'] as bool,
    );

Map<String, dynamic> _$ChangeFeeNotificationEntityToJson(
        ChangeFeeNotificationEntity instance) =>
    <String, dynamic>{
      'provider_name': instance.providerName,
      'subscribe_fee': instance.subscribeFee,
      'has_respond': instance.hasRespond,
    };
