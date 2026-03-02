import 'package:json_annotation/json_annotation.dart';

part 'currency_selection_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CurrencySelectionEntity {
  final int id;
  final String iso;
  final String name;

  CurrencySelectionEntity({
    required this.id,
    required this.iso,
    required this.name,
  });

  factory CurrencySelectionEntity.fromJson(Map<String, dynamic> json) {
    return _$CurrencySelectionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CurrencySelectionEntityToJson(this);
}
