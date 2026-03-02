import 'package:json_annotation/json_annotation.dart';

part 'amount_converter_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AmountConverterEntity {
  final num idr;
  final num gict;
  final num usdt;

  AmountConverterEntity({
    required this.idr,
    required this.gict,
    required this.usdt,
  });

  factory AmountConverterEntity.fromJson(Map<String, dynamic> json) {
    return _$AmountConverterEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AmountConverterEntityToJson(this);
}
