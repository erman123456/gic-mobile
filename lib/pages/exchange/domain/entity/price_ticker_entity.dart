import 'package:json_annotation/json_annotation.dart';

part 'price_ticker_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PriceTickerEntity {
  final double fromAmount;
  final String fromIso;
  final double toAmount;
  final String toIso;
  final double price;

  PriceTickerEntity({
    required this.fromAmount,
    required this.fromIso,
    required this.toAmount,
    required this.toIso,
    required this.price,
  });

  factory PriceTickerEntity.fromJson(Map<String, dynamic> json) {
    return _$PriceTickerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PriceTickerEntityToJson(this);
}
