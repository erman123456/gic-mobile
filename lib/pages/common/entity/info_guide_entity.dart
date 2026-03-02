import 'package:json_annotation/json_annotation.dart';

part 'info_guide_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class InfoGuideEntity {
  @JsonKey(defaultValue: '')
  final String key;

  @JsonKey(defaultValue: '')
  final String description;

  InfoGuideEntity({
    required this.key,
    required this.description,
  });

  factory InfoGuideEntity.fromJson(Map<String, dynamic> json) {
    return _$InfoGuideEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$InfoGuideEntityToJson(this);
}
