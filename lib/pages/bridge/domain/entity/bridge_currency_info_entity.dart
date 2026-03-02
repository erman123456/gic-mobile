import 'package:json_annotation/json_annotation.dart';

part 'bridge_currency_info_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BridgeCurrencyInfoEntity {
  final int id;
  final String iso;
  final String description;
  final String icon;
  final num balance;

  BridgeCurrencyInfoEntity({
   required this.id,
   required this.iso,
   required this.description,
   required this.icon,
   required this.balance,
  });

  factory BridgeCurrencyInfoEntity.fromJson(Map<String, dynamic> json) {
    return _$BridgeCurrencyInfoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BridgeCurrencyInfoEntityToJson(this);
}

