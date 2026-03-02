import 'package:json_annotation/json_annotation.dart';

part 'currency_selected_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CurrencySelectedEntity {
  final int id;
  final String iso;
  final String name;

  CurrencySelectedEntity({
    required this.id,
    required this.iso,
    required this.name,
  });

  factory CurrencySelectedEntity.fromJson(Map<String, dynamic> json) {
    return _$CurrencySelectedEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CurrencySelectedEntityToJson(this);
}
