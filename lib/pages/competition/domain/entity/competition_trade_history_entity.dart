import 'package:json_annotation/json_annotation.dart';

part 'competition_trade_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionTradeHistoryEntity {
  final String symbol;
  final String action;
  final DateTime openDate;
  final DateTime closeDate;
  final num stopLoss;
  final num takeProfit;
  final num open;
  final num close;
  final num lots;
  final num pips;
  final num profit;
  final num digits;
  final num swap;

  CompetitionTradeHistoryEntity({
    required this.symbol,
    required this.action,
    required this.openDate,
    required this.closeDate,
    required this.stopLoss,
    required this.takeProfit,
    required this.open,
    required this.close,
    required this.lots,
    required this.pips,
    required this.profit,
    required this.digits,
    required this.swap,
  });

  factory CompetitionTradeHistoryEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionTradeHistoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionTradeHistoryEntityToJson(this);
}
