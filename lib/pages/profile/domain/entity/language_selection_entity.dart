import 'package:json_annotation/json_annotation.dart';

part 'language_selection_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class LanguageSelectionEntity {
  final String key;
  final String name;

  LanguageSelectionEntity({
    required this.key,
    required this.name,
  });

  factory LanguageSelectionEntity.fromJson(Map<String, dynamic> json) {
    return _$LanguageSelectionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LanguageSelectionEntityToJson(this);
}
