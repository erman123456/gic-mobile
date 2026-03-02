import 'package:json_annotation/json_annotation.dart';

part 'market_maker_free_sharing_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MarketMakerFreeSharingEntity {
  final num allTime;
  final num lastWeek;
  final num lastMonth;

  MarketMakerFreeSharingEntity({
    required this.allTime,
    required this.lastWeek,
    required this.lastMonth,
  });

  factory MarketMakerFreeSharingEntity.fromJson(Map<String, dynamic> json) {
    return _$MarketMakerFreeSharingEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MarketMakerFreeSharingEntityToJson(this);
}
