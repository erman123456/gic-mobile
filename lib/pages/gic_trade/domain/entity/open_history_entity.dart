import 'package:json_annotation/json_annotation.dart';

part 'open_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OpenHistoryListEntity {
  final String openDate;
  final String closeDate;
  final String symbol;
  final String action;
  final num lost;
  final num stopLost;
  final num takeProfit;
  final num open;
  final num close;
  final num pips;
  final num profit;
  final num digits;

  OpenHistoryListEntity({
    required this.openDate,
    required this.closeDate,
    required this.symbol,
    required this.action,
    required this.lost,
    required this.stopLost,
    required this.takeProfit,
    required this.open,
    required this.close,
    required this.pips,
    required this.profit,
    required this.digits,
  });

  factory OpenHistoryListEntity.fromJson(Map<String, dynamic> json) {
    return _$OpenHistoryListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OpenHistoryListEntityToJson(this);
}
