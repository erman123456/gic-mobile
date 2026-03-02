import 'package:json_annotation/json_annotation.dart';

part 'market_status_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MarketStatusEntity {
  final bool isShowExchange;
  final bool isShowTransfer;

  MarketStatusEntity({
    required this.isShowExchange,
    required this.isShowTransfer,
  });

  factory MarketStatusEntity.fromJson(Map<String, dynamic> json) {
    return _$MarketStatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MarketStatusEntityToJson(this);
}
