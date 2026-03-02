import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'open_trade_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OpenTradeEntity {
  final List<OpenTradeItemEntity> records;

  OpenTradeEntity({required this.records});

  factory OpenTradeEntity.fromJson(Map<String, dynamic> json) {
    return _$OpenTradeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OpenTradeEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OpenTradeItemEntity {
  final String symbol;
  final String action;
  final DateTime timecreate;
  final num priceopen;
  final num pricecurrent;
  final num pricesl;
  final num pricetp;
  final String lots;
  final num profit;
  final num swap;

  OpenTradeItemEntity({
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

  factory OpenTradeItemEntity.fromJson(Map<String, dynamic> json) {
    return _$OpenTradeItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OpenTradeItemEntityToJson(this);

  factory OpenTradeItemEntity.fake() {
    final faker = Faker();
    return OpenTradeItemEntity(
      symbol: faker.currency.code(),
      action: "BUY",
      timecreate: faker.date.dateTime(),
      priceopen: faker.randomGenerator.integer(5),
      pricecurrent: faker.randomGenerator.integer(5),
      pricesl: faker.randomGenerator.integer(5),
      pricetp: faker.randomGenerator.integer(5),
      lots: faker.randomGenerator.string(4),
      profit: faker.randomGenerator.integer(5),
      swap: faker.randomGenerator.integer(5),
    );
  }
}
