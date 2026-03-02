// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fund_transfer_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FundTransferFailEntity _$FundTransferFailEntityFromJson(
        Map<String, dynamic> json) =>
    FundTransferFailEntity(
      amount:
          (json['amount'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$FundTransferFailEntityToJson(
        FundTransferFailEntity instance) =>
    <String, dynamic>{
      'amount': instance.amount,
    };
