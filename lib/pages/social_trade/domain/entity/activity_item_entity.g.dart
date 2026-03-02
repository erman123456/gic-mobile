// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_item_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityItemEntity _$ActivityItemEntityFromJson(Map<String, dynamic> json) =>
    ActivityItemEntity(
      profit: json['profit'] as num,
      deposit: json['deposit'] as num,
      commission: json['commission'] as num,
    );

Map<String, dynamic> _$ActivityItemEntityToJson(ActivityItemEntity instance) =>
    <String, dynamic>{
      'profit': instance.profit,
      'deposit': instance.deposit,
      'commission': instance.commission,
    };
