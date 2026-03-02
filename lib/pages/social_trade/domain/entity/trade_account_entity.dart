import 'package:json_annotation/json_annotation.dart';

part 'trade_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TradeAccountEntity {
  final String loginNumber;
  final num balance;
  final String type;

  TradeAccountEntity({
    required this.loginNumber,
    required this.balance,
    required this.type,
  });

  factory TradeAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$TradeAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TradeAccountEntityToJson(this);
}
