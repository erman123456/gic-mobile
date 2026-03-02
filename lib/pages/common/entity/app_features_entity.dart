import 'package:json_annotation/json_annotation.dart';

part 'app_features_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AppFeaturesEntity {
  final int id;
  final bool isActive;
  final String name;
  final String key;
  final String description;

  AppFeaturesEntity({
    required this.id,
    required this.isActive,
    required this.name,
    required this.key,
    required this.description,
  });

  factory AppFeaturesEntity.fromJson(Map<String, dynamic> json) {
    return _$AppFeaturesEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AppFeaturesEntityToJson(this);
}
