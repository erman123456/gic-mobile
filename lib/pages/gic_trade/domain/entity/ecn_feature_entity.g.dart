// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ecn_feature_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EcnFeatureEntity _$EcnFeatureEntityFromJson(Map<String, dynamic> json) =>
    EcnFeatureEntity(
      leverage: (json['leverage'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      feeAndCommission: json['fee_and_commission'] as String,
      swap: json['swap'] as String,
      minimumLotSize: json['minimum_lot_size'] as String,
      maximumLotSize: json['maximum_lot_size'] as String,
      orderExecution: json['order_execution'] as String,
      minimumDeposit: json['minimum_deposit'] as String,
      hedgedMarginPercentage: json['hedged_margin_percentage'] as String,
      marginCallPercentage: json['margin_call_percentage'] as String,
      stopOutPercentage: json['stop_out_percentage'] as String,
      negativeBalanceProtection: json['negative_balance_protection'] as String,
      isCanCreate: json['is_can_create'] as bool,
    );

Map<String, dynamic> _$EcnFeatureEntityToJson(EcnFeatureEntity instance) =>
    <String, dynamic>{
      'leverage': instance.leverage.map((e) => e.toJson()).toList(),
      'fee_and_commission': instance.feeAndCommission,
      'swap': instance.swap,
      'minimum_lot_size': instance.minimumLotSize,
      'maximum_lot_size': instance.maximumLotSize,
      'order_execution': instance.orderExecution,
      'minimum_deposit': instance.minimumDeposit,
      'hedged_margin_percentage': instance.hedgedMarginPercentage,
      'margin_call_percentage': instance.marginCallPercentage,
      'stop_out_percentage': instance.stopOutPercentage,
      'negative_balance_protection': instance.negativeBalanceProtection,
      'is_can_create': instance.isCanCreate,
    };
