import 'package:json_annotation/json_annotation.dart';

part 'detail_buy_market_nft_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailBuyMarketNftEntity {

  final num price;
  final num balance;
  final num total;
  final String name;
  final String iso;

  DetailBuyMarketNftEntity({
    required this.price,
    required this.balance,
    required this.total,
    required this.name,
    required this.iso,
  });

  factory DetailBuyMarketNftEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailBuyMarketNftEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailBuyMarketNftEntityToJson(this);
}
