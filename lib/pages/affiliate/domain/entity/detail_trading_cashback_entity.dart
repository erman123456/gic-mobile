import 'package:json_annotation/json_annotation.dart';

part 'detail_trading_cashback_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailTradingCashbackEntity {
  final List<DetailTradingCashbackItemEntity> records;

  DetailTradingCashbackEntity({required this.records});

  factory DetailTradingCashbackEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailTradingCashbackEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailTradingCashbackEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailTradingCashbackItemEntity {
  final DateTime payTime;
  final num login;
  final String symbol;
  final num closeVolume;
  final num traderComm;
  final num netComm;

  DetailTradingCashbackItemEntity({
    required this.payTime,
    required this.login,
    required this.symbol,
    required this.closeVolume,
    required this.traderComm,
    required this.netComm,
  });

  factory DetailTradingCashbackItemEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailTradingCashbackItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() =>
      _$DetailTradingCashbackItemEntityToJson(this);
}
