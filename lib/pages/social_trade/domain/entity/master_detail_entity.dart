import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/chart_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'master_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterDetailEntity {
  final MasterDetailBaseData baseData;
  final MasterDetailGeneral general;
  final List<AdvancedStatisticsEntity> advancedStatistics;
  final ChartEntity dailyChart;
  final ChartEntity monthlyChart;
  final RecommendedEntity recommended;

  MasterDetailEntity({
    required this.baseData,
    required this.general,
    required this.advancedStatistics,
    required this.dailyChart,
    required this.monthlyChart,
    required this.recommended,
  });

  factory MasterDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterDetailEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterDetailBaseData {
  final String accountName;
  final String image;
  final num follower;
  final String gain;
  final String drawdown;
  final FollowFeeTypeEntity followFeeType;
  final double? profitSharingPercentage;
  final num? subscriberFee;
  final String description;
  final String serverName;
  final int serverId;
  final DateTime joinDate;
  final String reputation;
  final bool isAllowPs;
  final bool isVerified;
  final String? shareProfileUrl;
  final String? shareProfileSubject;
  final int status;

  MasterDetailBaseData({
    required this.accountName,
    required this.image,
    required this.follower,
    required this.gain,
    required this.drawdown,
    required this.followFeeType,
    required this.profitSharingPercentage,
    required this.subscriberFee,
    required this.description,
    required this.serverName,
    required this.serverId,
    required this.joinDate,
    required this.reputation,
    required this.isAllowPs,
    required this.isVerified,
    required this.shareProfileUrl,
    required this.shareProfileSubject,
    required this.status,
  });

  factory MasterDetailBaseData.fromJson(Map<String, dynamic> json) {
    return _$MasterDetailBaseDataFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterDetailBaseDataToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterDetailGeneral {
  final String profit;
  final String balance;
  final String equity;
  final String floatingPl;
  final String deposits;
  final String withdrawals;
  final String trades;
  final String pips;
  final String expectancy;
  final String won;
  final String daily;
  final String monthly;
  final String lots;
  final String tradesPerMonth;

  MasterDetailGeneral({
    required this.profit,
    required this.balance,
    required this.equity,
    required this.floatingPl,
    required this.deposits,
    required this.withdrawals,
    required this.trades,
    required this.pips,
    required this.expectancy,
    required this.won,
    required this.daily,
    required this.monthly,
    required this.lots,
    required this.tradesPerMonth,
  });

  factory MasterDetailGeneral.fromJson(Map<String, dynamic> json) {
    return _$MasterDetailGeneralFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterDetailGeneralToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowFeeTypeEntity {
  final int id;
  final String description;
  final String name;

  FollowFeeTypeEntity({
    required this.id,
    required this.description,
    required this.name,
  });

  factory FollowFeeTypeEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowFeeTypeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowFeeTypeEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RecommendedEntity {
  final String followMethod;
  final num followEquity;
  final ItemEntity followingOption;

  RecommendedEntity({
    required this.followMethod,
    required this.followEquity,
    required this.followingOption,
  });

  factory RecommendedEntity.fromJson(Map<String, dynamic> json) {
    return _$RecommendedEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RecommendedEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AdvancedStatisticsEntity {
  final String key;
  final String value;

  AdvancedStatisticsEntity({
    required this.key,
    required this.value,
  });

  factory AdvancedStatisticsEntity.fromJson(Map<String, dynamic> json) {
    return _$AdvancedStatisticsEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AdvancedStatisticsEntityToJson(this);
}
