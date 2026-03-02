// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterListEntity _$MasterListEntityFromJson(Map<String, dynamic> json) =>
    MasterListEntity(
      records: (json['records'] as List<dynamic>)
          .map((e) => MasterListItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MasterListEntityToJson(MasterListEntity instance) =>
    <String, dynamic>{
      'records': instance.records.map((e) => e.toJson()).toList(),
    };

MasterListItemEntity _$MasterListItemEntityFromJson(
        Map<String, dynamic> json) =>
    MasterListItemEntity(
      id: json['id'] as num,
      memberId: json['member_id'] as num,
      accountNumber: json['account_number'] as String,
      followerCharge: json['follower_charge'] as num,
      name: json['name'] as String,
      gain: json['gain'] as String,
      serverName: json['server_name'] as String,
      image: json['image'] as String,
      follower: json['follower'] as num,
      maxdrawdown: json['maxdrawdown'] as num,
      chartDaily:
          ChartEntity.fromJson(json['chart_daily'] as Map<String, dynamic>),
      monthlyChart:
          ChartEntity.fromJson(json['monthly_chart'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MasterListItemEntityToJson(
        MasterListItemEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'member_id': instance.memberId,
      'account_number': instance.accountNumber,
      'follower_charge': instance.followerCharge,
      'name': instance.name,
      'server_name': instance.serverName,
      'image': instance.image,
      'follower': instance.follower,
      'gain': instance.gain,
      'maxdrawdown': instance.maxdrawdown,
      'chart_daily': instance.chartDaily.toJson(),
      'monthly_chart': instance.monthlyChart.toJson(),
    };
