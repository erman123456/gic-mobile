import 'package:json_annotation/json_annotation.dart';

part 'claim_gas_fee_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ClaimGasFeeEntity {
  @JsonKey(defaultValue: -1)
  final double reward;

  final double amount;
  final String iso;

  ClaimGasFeeEntity({
    required this.reward,
    required this.amount,
    required this.iso,
  });

  factory ClaimGasFeeEntity.fromJson(Map<String, dynamic> json) {
    return _$ClaimGasFeeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClaimGasFeeEntityToJson(this);
}
