// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_bill_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowBillEntity _$FollowBillEntityFromJson(Map<String, dynamic> json) =>
    FollowBillEntity(
      fees: (json['fees'] as List<dynamic>)
          .map((e) => BillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: json['total'] as String,
    );

Map<String, dynamic> _$FollowBillEntityToJson(FollowBillEntity instance) =>
    <String, dynamic>{
      'fees': instance.fees.map((e) => e.toJson()).toList(),
      'total': instance.total,
    };

BillItem _$BillItemFromJson(Map<String, dynamic> json) => BillItem(
      name: json['name'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$BillItemToJson(BillItem instance) => <String, dynamic>{
      'name': instance.name,
      'value': instance.value,
    };
