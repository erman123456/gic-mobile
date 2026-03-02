import 'package:json_annotation/json_annotation.dart';

part 'market_maker_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MarketMakerEntity {
  final num allTime;
  final num lastWeek;
  final num lastMonth;
  MarketMakerEntity({
    required this.allTime,
    required this.lastWeek,
    required this.lastMonth,
});



  factory MarketMakerEntity.fromJson(Map<String, dynamic> json) {
    return _$MarketMakerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MarketMakerEntityToJson(this);
}
