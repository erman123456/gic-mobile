// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_balance_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserBalanceEntity _$UserBalanceEntityFromJson(Map<String, dynamic> json) =>
    UserBalanceEntity(
      gicGict: json['gic_gict'] as num,
      gicGictToIdr: json['gic_gict_to_idr'] as num,
      gicGictRate: json['gic_gict_rate'] as num,
      gicGictChange: json['gic_gict_change'] as String,
      primadaxGict: json['primadax_gict'] as num,
      primadaxGictToIdr: json['primadax_gict_to_idr'] as num,
      primadaxIdr: json['primadax_idr'] as num,
      primadaxIdrToGict: json['primadax_idr_to_gict'] as num,
      wgicGict: json['wgic_gict'] as num,
      wgicGictToIdr: json['wgic_gict_to_idr'] as num,
      wgicGictRate: json['wgic_gict_rate'] as num,
      wgicGictChange: json['wgic_gict_change'] as String,
      totalIdrEstimation: json['total_idr_estimation'] as num,
      totalGictEstimation: json['total_gict_estimation'] as num,
      hasUnclaimedFreeNft: json['has_unclaimed_free_nft'] as bool? ?? false,
      listMt5Account: (json['mt5_gict'] as List<dynamic>)
          .map((e) => Mt5AccountEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserBalanceEntityToJson(UserBalanceEntity instance) =>
    <String, dynamic>{
      'gic_gict': instance.gicGict,
      'gic_gict_to_idr': instance.gicGictToIdr,
      'gic_gict_rate': instance.gicGictRate,
      'gic_gict_change': instance.gicGictChange,
      'primadax_gict': instance.primadaxGict,
      'primadax_gict_to_idr': instance.primadaxGictToIdr,
      'primadax_idr': instance.primadaxIdr,
      'primadax_idr_to_gict': instance.primadaxIdrToGict,
      'wgic_gict': instance.wgicGict,
      'wgic_gict_to_idr': instance.wgicGictToIdr,
      'wgic_gict_rate': instance.wgicGictRate,
      'wgic_gict_change': instance.wgicGictChange,
      'total_idr_estimation': instance.totalIdrEstimation,
      'total_gict_estimation': instance.totalGictEstimation,
      'has_unclaimed_free_nft': instance.hasUnclaimedFreeNft,
      'mt5_gict': instance.listMt5Account.map((e) => e.toJson()).toList(),
    };

Mt5AccountEntity _$Mt5AccountEntityFromJson(Map<String, dynamic> json) =>
    Mt5AccountEntity(
      balance: json['balance'] as num,
      loginNumber: json['login_number'] as String,
    );

Map<String, dynamic> _$Mt5AccountEntityToJson(Mt5AccountEntity instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'login_number': instance.loginNumber,
    };
