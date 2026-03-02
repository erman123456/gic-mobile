import 'package:json_annotation/json_annotation.dart';

part 'ecn_spread_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class EcnSpreadEntity {
  final String description;
  final String minSpreadValue;

  EcnSpreadEntity({
    required this.description,
    required this.minSpreadValue,
  });

  factory EcnSpreadEntity.fromJson(Map<String, dynamic> json) {
    return _$EcnSpreadEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EcnSpreadEntityToJson(this);
}
