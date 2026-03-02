import 'package:json_annotation/json_annotation.dart';

part 'competition_trade_open_trade_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionTradeOpenPositionEntity {
  final String symbol;
  final String action;
  final DateTime timecreate;
  final num priceopen;
  final num pricecurrent;
  final num pricesl;
  final num pricetp;
  final num lots;
  final num profit;

  CompetitionTradeOpenPositionEntity({
    required this.symbol,
    required this.action,
    required this.timecreate,
    required this.priceopen,
    required this.pricecurrent,
    required this.pricesl,
    required this.pricetp,
    required this.lots,
    required this.profit,
  });

  factory CompetitionTradeOpenPositionEntity.fromJson(
      Map<String, dynamic> json) {
    return _$CompetitionTradeOpenPositionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() =>
      _$CompetitionTradeOpenPositionEntityToJson(this);
}
