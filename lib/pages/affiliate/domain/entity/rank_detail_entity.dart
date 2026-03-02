import 'package:json_annotation/json_annotation.dart';

part 'rank_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RankDetailEntity {
  final bool isRegistered;
  final String currentRank;
  final String currentRankCommission;
  final String currentRankCommissionUnit;
  final String currentRankImage;
  final double currentTotalEquityDownline;
  final String currentTotalEquityDownlineUnit;
  final int currentTotalDownline;
  final String currentTotalDownlineUnit;
  final double nextTotalEquityDownline;
  final String nextTotalEquityDownlineUnit;
  final int nextTotalDownline;
  final String nextTotalDownlineUnit;
  final String nextRank;
  final String description;

  final List<RankItemEntity> rank;
  final List<String> rules;

  RankDetailEntity({
    required this.isRegistered,
    required this.currentRank,
    required this.currentRankCommission,
    required this.currentRankCommissionUnit,
    required this.currentRankImage,
    required this.currentTotalEquityDownline,
    required this.currentTotalEquityDownlineUnit,
    required this.currentTotalDownline,
    required this.currentTotalDownlineUnit,
    required this.nextTotalEquityDownline,
    required this.nextTotalEquityDownlineUnit,
    required this.nextTotalDownline,
    required this.nextTotalDownlineUnit,
    required this.nextRank,
    required this.description,
    required this.rank,
    required this.rules,
  });

  factory RankDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$RankDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RankDetailEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RankItemEntity {
  final String rank;
  final String image;
  final String commission;
  final String commissionUnit;

  RankItemEntity({
    required this.rank,
    required this.image,
    required this.commission,
    required this.commissionUnit,
  });

  factory RankItemEntity.fromJson(Map<String, dynamic> json) {
    return _$RankItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RankItemEntityToJson(this);
}
