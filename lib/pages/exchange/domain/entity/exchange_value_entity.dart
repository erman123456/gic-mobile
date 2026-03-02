import 'package:json_annotation/json_annotation.dart';

part 'exchange_value_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ExchangeValueEntity {
  final num price;
  final num accquired;
  final num netbuy;
  final num fee;

  ExchangeValueEntity({
    required this.price,
    required this.accquired,
    required this.netbuy,
    required this.fee,
  });

  factory ExchangeValueEntity.fromJson(Map<String, dynamic> json) {
    return _$ExchangeValueEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ExchangeValueEntityToJson(this);
}
