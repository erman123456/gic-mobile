// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_fee_provider_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeFeeProviderEntity _$ChangeFeeProviderEntityFromJson(
        Map<String, dynamic> json) =>
    ChangeFeeProviderEntity(
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      subscriberCharge: json['subscriber_charge'] as num,
      adminFee: json['admin_fee'] as num,
      totalFee: json['total_fee'] as num,
      balance: json['balance'] as num,
    );

Map<String, dynamic> _$ChangeFeeProviderEntityToJson(
        ChangeFeeProviderEntity instance) =>
    <String, dynamic>{
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'subscriber_charge': instance.subscriberCharge,
      'admin_fee': instance.adminFee,
      'total_fee': instance.totalFee,
      'balance': instance.balance,
    };
