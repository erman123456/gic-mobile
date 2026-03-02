import 'package:json_annotation/json_annotation.dart';

part 'minimum_deposit_amount_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MinimumDepositAmountEntity {
  final double minimumDepositAmount;

  MinimumDepositAmountEntity({
    required this.minimumDepositAmount,
  });

  factory MinimumDepositAmountEntity.fromJson(Map<String, dynamic> json) {
    return _$MinimumDepositAmountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MinimumDepositAmountEntityToJson(this);
}
