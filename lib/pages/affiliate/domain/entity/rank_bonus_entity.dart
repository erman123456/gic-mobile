import 'package:json_annotation/json_annotation.dart';

part 'rank_bonus_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RankBonusEntity {
  final num allTime;
  final num lastWeek;
  final num lastMonth;

  RankBonusEntity({
    required this.allTime,
    required this.lastWeek,
    required this.lastMonth,
  });


  factory RankBonusEntity.fromJson(Map<String, dynamic> json) {
    return _$RankBonusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RankBonusEntityToJson(this);
}
