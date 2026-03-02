import 'package:json_annotation/json_annotation.dart';

part 'trading_cashback_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TradingCashbackEntity {
  final num allTime;
  final num lastWeek;
  final num lastMonth;

  TradingCashbackEntity({
    required this.allTime,
    required this.lastWeek,
    required this.lastMonth,
  });

  factory TradingCashbackEntity.fromJson(Map<String, dynamic> json) {
    return _$TradingCashbackEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TradingCashbackEntityToJson(this);
}
