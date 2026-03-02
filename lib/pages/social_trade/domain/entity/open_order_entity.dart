import 'package:faker/faker.dart';
import 'package:json_annotation/json_annotation.dart';

part 'open_order_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OpenOrderEntity {
  final List<OpenOrderItemEntity> records;

  OpenOrderEntity({required this.records});

  factory OpenOrderEntity.fromJson(Map<String, dynamic> json) {
    return _$OpenOrderEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OpenOrderEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OpenOrderItemEntity {
  final DateTime openDate;
  final String symbol;
  final String action;
  final String lots;
  final num openPrice;
  final num sl;
  final num tp;

  OpenOrderItemEntity({
    required this.openDate,
    required this.symbol,
    required this.action,
    required this.lots,
    required this.openPrice,
    required this.sl,
    required this.tp,
  });

  factory OpenOrderItemEntity.fromJson(Map<String, dynamic> json) {
    return _$OpenOrderItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OpenOrderItemEntityToJson(this);

  factory OpenOrderItemEntity.fake() {
    final faker = Faker();
    return OpenOrderItemEntity(
      openDate: faker.date.dateTime(),
      symbol: faker.currency.code(),
      action: 'BUY',
      lots: faker.randomGenerator.string(3),
      openPrice: faker.randomGenerator.integer(5),
      sl: faker.randomGenerator.integer(5),
      tp: faker.randomGenerator.integer(5),
    );
  }
}
