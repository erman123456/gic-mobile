import 'package:json_annotation/json_annotation.dart';

part 'gic_trade_open_trade_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GicTradeOpenTradeEntity {
  final List<GicTradeOpenTradeItemEntity> records;

  GicTradeOpenTradeEntity({required this.records});

  factory GicTradeOpenTradeEntity.fromJson(Map<String, dynamic> json) {
    return _$GicTradeOpenTradeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GicTradeOpenTradeEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GicTradeOpenTradeItemEntity {
  final String symbol;
  final String action;
  final DateTime timecreate;
  final num priceopen;
  final num pricecurrent;
  final num pricesl;
  final num pricetp;
  final num lots;
  final num profit;
  final num swap;

  GicTradeOpenTradeItemEntity({
    required this.symbol,
    required this.action,
    required this.timecreate,
    required this.priceopen,
    required this.pricecurrent,
    required this.pricesl,
    required this.pricetp,
    required this.lots,
    required this.profit,
    required this.swap,
  });

  factory GicTradeOpenTradeItemEntity.fromJson(Map<String, dynamic> json) {
    return _$GicTradeOpenTradeItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GicTradeOpenTradeItemEntityToJson(this);
}
