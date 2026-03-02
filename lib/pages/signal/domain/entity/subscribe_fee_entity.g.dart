// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscribe_fee_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscribeFeeEntity _$SubscribeFeeEntityFromJson(Map<String, dynamic> json) =>
    SubscribeFeeEntity(
      signalSubscribeFee: json['signal_subscribe_fee'] as num,
      period: json['period'] as String,
      total: json['total'] as num,
    );

Map<String, dynamic> _$SubscribeFeeEntityToJson(SubscribeFeeEntity instance) =>
    <String, dynamic>{
      'signal_subscribe_fee': instance.signalSubscribeFee,
      'period': instance.period,
      'total': instance.total,
    };
