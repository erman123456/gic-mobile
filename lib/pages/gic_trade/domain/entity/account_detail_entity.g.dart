// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountDetailEntity _$AccountDetailEntityFromJson(Map<String, dynamic> json) =>
    AccountDetailEntity(
      loginNumber: json['login_number'] as String,
      balance: json['balance'] as num,
      margin: json['margin'] as num,
      equity: json['equity'] as num,
      marginFree: json['marginfree'] as num,
      marginLevel: json['marginlevel'] as num,
      type: json['type'] as String,
      typeId: json['type_id'] as int,
      comment: json['comment'] as String,
      serverId: json['server_id'] as int,
      server: json['server'] as String,
      description: json['description'] as String,
      leverage: json['leverage'] as String,
      profit: json['profit'] as num,
      totalProfit: json['total_profit'] as num,
      isPlDisable: json['is_pl_disable'] as bool,
      isMmConnect: json['is_mm_connect'] as bool? ?? false,
      isMmConnectDisable: json['is_mm_connect_disable'] as bool,
      mmConnectStatus: json['mm_connect_status'] as String,
      mmConnectDescription: json['mm_connect_description'] as String,
    );

Map<String, dynamic> _$AccountDetailEntityToJson(
        AccountDetailEntity instance) =>
    <String, dynamic>{
      'login_number': instance.loginNumber,
      'balance': instance.balance,
      'margin': instance.margin,
      'equity': instance.equity,
      'marginfree': instance.marginFree,
      'marginlevel': instance.marginLevel,
      'type': instance.type,
      'leverage': instance.leverage,
      'comment': instance.comment,
      'type_id': instance.typeId,
      'server_id': instance.serverId,
      'server': instance.server,
      'description': instance.description,
      'is_pl_disable': instance.isPlDisable,
      'is_mm_connect_disable': instance.isMmConnectDisable,
      'mm_connect_status': instance.mmConnectStatus,
      'mm_connect_description': instance.mmConnectDescription,
      'total_profit': instance.totalProfit,
      'profit': instance.profit,
      'is_mm_connect': instance.isMmConnect,
    };
