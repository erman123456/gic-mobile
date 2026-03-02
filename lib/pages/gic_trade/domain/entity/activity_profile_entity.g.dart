// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_profile_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityProfileEntity _$ActivityProfileEntityFromJson(
        Map<String, dynamic> json) =>
    ActivityProfileEntity(
      profit: json['profit'] as num,
      swap: json['swap'] as num,
      deposit: json['deposit'] as num,
      commission: json['commission'] as num,
    );

Map<String, dynamic> _$ActivityProfileEntityToJson(
        ActivityProfileEntity instance) =>
    <String, dynamic>{
      'profit': instance.profit,
      'swap': instance.swap,
      'deposit': instance.deposit,
      'commission': instance.commission,
    };
