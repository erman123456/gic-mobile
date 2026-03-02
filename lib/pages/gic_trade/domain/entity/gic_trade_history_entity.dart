import 'package:json_annotation/json_annotation.dart';

part 'gic_trade_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GicTradeHistoryEntity {
  final List<GicTradeHistoryItemEntity> records;

  GicTradeHistoryEntity({required this.records});

  factory GicTradeHistoryEntity.fromJson(Map<String, dynamic> json) {
    return _$GicTradeHistoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GicTradeHistoryEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GicTradeHistoryItemEntity {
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
  final num commission;

  GicTradeHistoryItemEntity({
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
    required this.commission,
  });

  factory GicTradeHistoryItemEntity.fromJson(Map<String, dynamic> json) {
    return _$GicTradeHistoryItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GicTradeHistoryItemEntityToJson(this);
}
