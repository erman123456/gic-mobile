import 'package:json_annotation/json_annotation.dart';

part 'language_selected_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class LanguageSelectedEntity {
  final String languageKey;
  final String name;

  LanguageSelectedEntity({
    required this.languageKey,
    required this.name,
  });

  factory LanguageSelectedEntity.fromJson(Map<String, dynamic> json) {
    return _$LanguageSelectedEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LanguageSelectedEntityToJson(this);
}
