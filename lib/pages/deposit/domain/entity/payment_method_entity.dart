import 'package:json_annotation/json_annotation.dart';

part 'payment_method_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PaymentMethodEntity {
  final String code;
  final String name;

  PaymentMethodEntity({
    required this.code,
    required this.name,
  });

  factory PaymentMethodEntity.fromJson(Map<String, dynamic> json) {
    return _$PaymentMethodEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PaymentMethodEntityToJson(this);
}
