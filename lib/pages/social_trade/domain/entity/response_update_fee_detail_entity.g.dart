// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_update_fee_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseUpdateFeeDetailEntity _$ResponseUpdateFeeDetailEntityFromJson(
        Map<String, dynamic> json) =>
    ResponseUpdateFeeDetailEntity(
      from: json['from'] as String,
      to: json['to'] as String,
      master: json['master'] as String,
      feeType: json['fee_type'] as String,
      feeValue: json['fee_value'] as String,
      hasRespond: json['has_respond'] as bool,
    );

Map<String, dynamic> _$ResponseUpdateFeeDetailEntityToJson(
        ResponseUpdateFeeDetailEntity instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'master': instance.master,
      'fee_type': instance.feeType,
      'fee_value': instance.feeValue,
      'has_respond': instance.hasRespond,
    };
