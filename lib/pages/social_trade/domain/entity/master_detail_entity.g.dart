// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MasterDetailEntity _$MasterDetailEntityFromJson(Map<String, dynamic> json) =>
    MasterDetailEntity(
      baseData: MasterDetailBaseData.fromJson(
          json['base_data'] as Map<String, dynamic>),
      general:
          MasterDetailGeneral.fromJson(json['general'] as Map<String, dynamic>),
      advancedStatistics: (json['advanced_statistics'] as List<dynamic>)
          .map((e) =>
              AdvancedStatisticsEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      dailyChart:
          ChartEntity.fromJson(json['daily_chart'] as Map<String, dynamic>),
      monthlyChart:
          ChartEntity.fromJson(json['monthly_chart'] as Map<String, dynamic>),
      recommended: RecommendedEntity.fromJson(
          json['recommended'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MasterDetailEntityToJson(MasterDetailEntity instance) =>
    <String, dynamic>{
      'base_data': instance.baseData.toJson(),
      'general': instance.general.toJson(),
      'advanced_statistics':
          instance.advancedStatistics.map((e) => e.toJson()).toList(),
      'daily_chart': instance.dailyChart.toJson(),
      'monthly_chart': instance.monthlyChart.toJson(),
      'recommended': instance.recommended.toJson(),
    };

MasterDetailBaseData _$MasterDetailBaseDataFromJson(
        Map<String, dynamic> json) =>
    MasterDetailBaseData(
      accountName: json['account_name'] as String,
      image: json['image'] as String,
      follower: json['follower'] as num,
      gain: json['gain'] as String,
      drawdown: json['drawdown'] as String,
      followFeeType: FollowFeeTypeEntity.fromJson(
          json['follow_fee_type'] as Map<String, dynamic>),
      profitSharingPercentage:
          (json['profit_sharing_percentage'] as num?)?.toDouble(),
      subscriberFee: json['subscriber_fee'] as num?,
      description: json['description'] as String,
      serverName: json['server_name'] as String,
      serverId: json['server_id'] as int,
      joinDate: DateTime.parse(json['join_date'] as String),
      reputation: json['reputation'] as String,
      isAllowPs: json['is_allow_ps'] as bool,
      isVerified: json['is_verified'] as bool,
      shareProfileUrl: json['share_profile_url'] as String?,
      shareProfileSubject: json['share_profile_subject'] as String?,
      status: json['status'] as int,
    );

Map<String, dynamic> _$MasterDetailBaseDataToJson(
        MasterDetailBaseData instance) =>
    <String, dynamic>{
      'account_name': instance.accountName,
      'image': instance.image,
      'follower': instance.follower,
      'gain': instance.gain,
      'drawdown': instance.drawdown,
      'follow_fee_type': instance.followFeeType.toJson(),
      'profit_sharing_percentage': instance.profitSharingPercentage,
      'subscriber_fee': instance.subscriberFee,
      'description': instance.description,
      'server_name': instance.serverName,
      'server_id': instance.serverId,
      'join_date': instance.joinDate.toIso8601String(),
      'reputation': instance.reputation,
      'is_allow_ps': instance.isAllowPs,
      'is_verified': instance.isVerified,
      'share_profile_url': instance.shareProfileUrl,
      'share_profile_subject': instance.shareProfileSubject,
      'status': instance.status,
    };

MasterDetailGeneral _$MasterDetailGeneralFromJson(Map<String, dynamic> json) =>
    MasterDetailGeneral(
      profit: json['profit'] as String,
      balance: json['balance'] as String,
      equity: json['equity'] as String,
      floatingPl: json['floating_pl'] as String,
      deposits: json['deposits'] as String,
      withdrawals: json['withdrawals'] as String,
      trades: json['trades'] as String,
      pips: json['pips'] as String,
      expectancy: json['expectancy'] as String,
      won: json['won'] as String,
      daily: json['daily'] as String,
      monthly: json['monthly'] as String,
      lots: json['lots'] as String,
      tradesPerMonth: json['trades_per_month'] as String,
    );

Map<String, dynamic> _$MasterDetailGeneralToJson(
        MasterDetailGeneral instance) =>
    <String, dynamic>{
      'profit': instance.profit,
      'balance': instance.balance,
      'equity': instance.equity,
      'floating_pl': instance.floatingPl,
      'deposits': instance.deposits,
      'withdrawals': instance.withdrawals,
      'trades': instance.trades,
      'pips': instance.pips,
      'expectancy': instance.expectancy,
      'won': instance.won,
      'daily': instance.daily,
      'monthly': instance.monthly,
      'lots': instance.lots,
      'trades_per_month': instance.tradesPerMonth,
    };

FollowFeeTypeEntity _$FollowFeeTypeEntityFromJson(Map<String, dynamic> json) =>
    FollowFeeTypeEntity(
      id: json['id'] as int,
      description: json['description'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$FollowFeeTypeEntityToJson(
        FollowFeeTypeEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'name': instance.name,
    };

RecommendedEntity _$RecommendedEntityFromJson(Map<String, dynamic> json) =>
    RecommendedEntity(
      followMethod: json['follow_method'] as String,
      followEquity: json['follow_equity'] as num,
      followingOption:
          ItemEntity.fromJson(json['following_option'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecommendedEntityToJson(RecommendedEntity instance) =>
    <String, dynamic>{
      'follow_method': instance.followMethod,
      'follow_equity': instance.followEquity,
      'following_option': instance.followingOption.toJson(),
    };

AdvancedStatisticsEntity _$AdvancedStatisticsEntityFromJson(
        Map<String, dynamic> json) =>
    AdvancedStatisticsEntity(
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$AdvancedStatisticsEntityToJson(
        AdvancedStatisticsEntity instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': instance.value,
    };
